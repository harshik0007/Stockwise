import 'package:path/path.dart' as path;
import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';
import '../email_verification.dart';

class AppDatabase {
  static Future<Database> open() async {
    try {
      return await openDatabase(
        kIsWeb
            ? 'stockwise.db'
            : path.join(await getDatabasesPath(), 'stockwise.db'),
        version: 3,
        onConfigure: (db) => db.execute('PRAGMA foreign_keys = ON'),
        onUpgrade: (db, oldVersion, _) async {
          if (oldVersion < 3) await _inventorySchema(db);
        },
        onCreate: (db, _) async {
          await db.execute('''CREATE TABLE users (
        user_id INTEGER PRIMARY KEY,
        full_name TEXT NOT NULL,
        username TEXT NOT NULL COLLATE NOCASE UNIQUE CHECK(instr(username,'@') = 0),
        email TEXT NOT NULL COLLATE NOCASE UNIQUE,
        email_verified INTEGER NOT NULL CHECK(email_verified = 1),
        phone TEXT NOT NULL, shop_name TEXT NOT NULL, location TEXT NOT NULL,
        profile_image BLOB, password_hash TEXT NOT NULL,
        notifications_enabled INTEGER NOT NULL DEFAULT 1 CHECK(notifications_enabled IN (0,1))
      )''');
          await _inventorySchema(db);
        },
      );
    } catch (error) {
      if (!kIsWeb) rethrow;
      debugPrint(
        'StockWise browser database open failed (${error.runtimeType}).',
      );
      throw const AccountError(
        'Could not open browser storage. Run the StockWise Web launch setup and allow site storage.',
      );
    }
  }

  static Future<void> _inventorySchema(Database db) async {
    await db.execute('''CREATE TABLE IF NOT EXISTS products (
      product_id INTEGER PRIMARY KEY,user_id INTEGER NOT NULL REFERENCES users(user_id),
      product_code TEXT NOT NULL,name TEXT NOT NULL,category TEXT NOT NULL,description TEXT NOT NULL DEFAULT '',image BLOB,
      purchase_paise INTEGER NOT NULL CHECK(purchase_paise>=0),selling_paise INTEGER NOT NULL CHECK(selling_paise>=0),
      current_stock INTEGER NOT NULL CHECK(current_stock>=0),minimum_stock INTEGER NOT NULL CHECK(minimum_stock>=0),
      archived INTEGER NOT NULL DEFAULT 0,created_at INTEGER NOT NULL,updated_at INTEGER NOT NULL,
      UNIQUE(user_id,product_code))''');
    await db.execute('''CREATE TABLE IF NOT EXISTS sales (
      sale_id INTEGER PRIMARY KEY, product_id INTEGER NOT NULL REFERENCES products(product_id),
      product_name TEXT NOT NULL, quantity INTEGER NOT NULL CHECK(quantity>0),unit_paise INTEGER NOT NULL CHECK(unit_paise>=0),
      note TEXT NOT NULL,sold_at INTEGER NOT NULL)''');
    await db.execute(
      '''CREATE TABLE IF NOT EXISTS stock_movements (
      movement_id INTEGER PRIMARY KEY,product_id INTEGER NOT NULL REFERENCES products(product_id),
      quantity_change INTEGER NOT NULL CHECK(quantity_change<>0),reason TEXT NOT NULL,note TEXT NOT NULL,
      created_at INTEGER NOT NULL,sale_id INTEGER UNIQUE REFERENCES sales(sale_id))''',
    );
    await db.execute(
      'CREATE INDEX IF NOT EXISTS sales_product_date ON sales(product_id,sold_at)',
    );
  }
}
