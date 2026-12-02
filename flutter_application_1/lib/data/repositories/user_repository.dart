import 'dart:convert';
import 'dart:math';
import 'package:cryptography/cryptography.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:sqflite/sqflite.dart';
import '../database/app_database.dart';
import '../email_verification.dart';
import '../models/app_user.dart';

Future<String> _derive(List<String> args) async {
  final algorithm = Pbkdf2(
    macAlgorithm: Hmac.sha256(),
    iterations: 600000,
    bits: 256,
  );
  final key = await algorithm.deriveKeyFromPassword(
    password: args[0],
    nonce: base64Decode(args[1]),
  );
  return base64Encode(await key.extractBytes());
}

class UserRepository {
  static const storage = FlutterSecureStorage();
  static const sessionKey = 'stockwise.owner';
  static AppUser? current;
  static bool startupStockChecked = false;

  static Future<String> _hash(String password) async {
    if (password.length < 8) {
      throw const AccountError('Use at least 8 characters for the password.');
    }
    final random = Random.secure();
    final salt = base64Encode(List.generate(16, (_) => random.nextInt(256)));
    return '$salt:${await compute(_derive, [password, salt])}';
  }

  static Future<bool> _matches(String password, String stored) async {
    final parts = stored.split(':');
    final actual = await compute(_derive, [password, parts.first]);
    final a = base64Decode(actual), b = base64Decode(parts.last);
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a[i] ^ b[i];
    }
    return diff == 0;
  }

  static Future<void> available(
    String email,
    String username, {
    int? except,
  }) async {
    if (username.contains('@')) {
      throw const AccountError('Choose a username without @.');
    }
    final db = await AppDatabase.open();
    final rows = await db.query(
      'users',
      columns: ['user_id'],
      where: '(email = ? OR username = ?) AND user_id != ?',
      whereArgs: [email, username, except ?? -1],
    );
    if (rows.isNotEmpty) {
      throw const AccountError('Email or username already in use.');
    }
  }

  static Future<void> register(
    Map<String, Object?> profile,
    String password,
  ) async {
    final hash = await _hash(password);
    final db = await AppDatabase.open();
    late final int userId;
    try {
      userId = await db.insert('users', {
        ...profile,
        'password_hash': hash,
        'email_verified': 1,
      });
    } on DatabaseException catch (e) {
      if (e.isUniqueConstraintError()) {
        throw const AccountError('Email or username already in use.');
      }
      rethrow;
    }

    final rows = await db.query(
      'users',
      where: 'user_id = ?',
      whereArgs: [userId],
    );
    final owner = AppUser.fromRow(rows.single);
    await storage.write(key: sessionKey, value: owner.id.toString());
    current = owner;
    startupStockChecked = false;
  }

  static Future<void> login(String identity, String password) async {
    final db = await AppDatabase.open();
    final rows = await db.query(
      'users',
      where: 'email = ? OR username = ?',
      whereArgs: [identity.trim(), identity.trim()],
    );
    if (rows.isEmpty ||
        !await _matches(password, rows.first['password_hash'] as String)) {
      throw const AccountError('Incorrect email, username, or password.');
    }
    final owner = AppUser.fromRow(rows.first);
    await storage.write(key: sessionKey, value: owner.id.toString());
    startupStockChecked = false;
    current = owner;
  }

  static Future<bool> restore() async {
    final id = int.tryParse(await storage.read(key: sessionKey) ?? '');
    if (id == null) return false;
    final db = await AppDatabase.open();
    final rows = await db.query('users', where: 'user_id = ?', whereArgs: [id]);
    if (rows.isEmpty) {
      await logout();
      return false;
    }
    current = AppUser.fromRow(rows.first);
    return true;
  }

  static Future<void> logout() async {
    await storage.delete(key: sessionKey);
    current = null;
    startupStockChecked = false;
  }

  static Future<void> updateProfile(Map<String, Object?> fields) async {
    final id = current!.id;
    final db = await AppDatabase.open();
    await db.update('users', fields, where: 'user_id = ?', whereArgs: [id]);
    current = AppUser.fromRow(
      (await db.query('users', where: 'user_id = ?', whereArgs: [id])).single,
    );
  }

  static Future<void> requireLocalEmail(String email) async {
    final db = await AppDatabase.open();
    if ((await db.query(
      'users',
      columns: ['user_id'],
      where: 'email = ?',
      whereArgs: [email],
    )).isEmpty) {
      throw const AccountError('Use an email registered on this device.');
    }
  }

  static Future<void> reset(String email, String password) async {
    final db = await AppDatabase.open();
    final count = await db.update(
      'users',
      {'password_hash': await _hash(password)},
      where: 'email = ?',
      whereArgs: [email],
    );
    if (count != 1) throw const AccountError('Account unavailable.');
  }

  static Future<void> changePassword(
    String email,
    String old,
    String password,
  ) async {
    final owner = current;
    if (owner == null) throw const AccountError('Please log in.');
    if (email.trim().toLowerCase() != owner.email.toLowerCase()) {
      throw const AccountError('Enter your registered email.');
    }
    final db = await AppDatabase.open();
    final rows = await db.query(
      'users',
      columns: ['password_hash'],
      where: 'user_id = ?',
      whereArgs: [owner.id],
    );
    if (rows.isEmpty) throw const AccountError('Account unavailable.');
    final previousHash = rows.single['password_hash'] as String;
    if (!await _matches(old, previousHash)) {
      throw const AccountError('Current password is incorrect.');
    }
    if (old == password) {
      throw const AccountError('Choose a different new password.');
    }
    final count = await db.update(
      'users',
      {'password_hash': await _hash(password)},
      where: 'user_id = ? AND password_hash = ?',
      whereArgs: [owner.id, previousHash],
    );
    if (count != 1) {
      throw const AccountError('The password changed. Please try again.');
    }
  }
}
