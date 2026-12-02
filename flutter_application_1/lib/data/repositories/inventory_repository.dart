import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';
import '../database/app_database.dart';
import '../email_verification.dart';
import '../models/inventory.dart';
import 'user_repository.dart';

class InventoryRepository {
  static final revision = ValueNotifier<int>(0);
  static int get _owner =>
      UserRepository.current?.id ??
      (throw const AccountError('Please log in.'));
  static Future<Inventory>? _cached;
  static int? _cachedOwner;
  // Keep individual SQLite result rows below Android's CursorWindow limit.
  static const _photoChunkSize = 256 * 1024;
  static void refresh() {
    _cached = null;
    revision.value++;
  }

  static Future<Inventory> load() {
    final owner = UserRepository.current?.id;
    if (owner == null) {
      return Future.error(
        const AccountError('Please log in to view inventory.'),
      );
    }
    if (_cachedOwner != owner) {
      _cached = null;
      _cachedOwner = owner;
    }
    return _cached ??= _read(owner);
  }

  static Future<Inventory> _read(int owner) async {
    final db = await AppDatabase.open();
    return db.transaction((txn) async {
      final rows = await txn.rawQuery(
        '''
        SELECT product_id, product_code, name, category, description,
          purchase_paise, selling_paise, current_stock, minimum_stock,
          created_at, updated_at, length(image) AS image_size,
          CASE WHEN length(image) <= ? THEN image END AS image
        FROM products
        WHERE user_id = ? AND archived = 0
        ORDER BY product_id DESC
        ''',
        [_photoChunkSize, owner],
      );
      final products = <Product>[];
      for (final row in rows) {
        final size = row['image_size'] as int?;
        if (size == null || size <= _photoChunkSize) {
          products.add(Product.fromRow(row));
          continue;
        }
        final bytes = Uint8List(size);
        for (var offset = 0; offset < size; offset += _photoChunkSize) {
          final chunk = await txn.rawQuery(
            'SELECT substr(image, ?, ?) AS chunk FROM products WHERE product_id = ?',
            [offset + 1, _photoChunkSize, row['product_id']],
          );
          final part = chunk.single['chunk'] as Uint8List;
          bytes.setRange(offset, offset + part.length, part);
        }
        products.add(Product.fromRow({...row, 'image': bytes}));
      }
      final sales = await txn.rawQuery(
        'SELECT s.*,p.product_code FROM sales s JOIN products p ON p.product_id=s.product_id WHERE p.user_id=? ORDER BY sold_at DESC,sale_id DESC',
        [owner],
      );
      return Inventory(products, sales.map(Sale.fromRow).toList());
    });
  }

  static Future<List<StockMovement>> stockHistory(int productId) async {
    final owner = _owner;
    final db = await AppDatabase.open();
    final rows = await db.rawQuery(
      '''
      SELECT m.quantity_change, m.reason, m.note, m.created_at, p.current_stock
      FROM stock_movements m
      JOIN products p ON p.product_id = m.product_id
      WHERE p.user_id = ? AND m.product_id = ?
      ORDER BY m.movement_id DESC
    ''',
      [owner, productId],
    );
    if (rows.isEmpty) return [];
    var balance = rows.first['current_stock'] as int;
    final history = <StockMovement>[];
    for (final row in rows) {
      final movement = StockMovement.fromRow(row, balance);
      history.add(movement);
      balance -= movement.quantity;
    }
    return history;
  }

  static Future<void> saveProduct({
    Product? product,
    required String name,
    required String category,
    required String description,
    required String purchase,
    required String price,
    required String minimum,
    String opening = '0',
    Uint8List? image,
  }) async {
    final owner = _owner;
    if (name.trim().isEmpty || category.trim().isEmpty)
      throw const AccountError('Enter the product name and category.');
    final now = DateTime.now().millisecondsSinceEpoch;
    final fields = <String, Object?>{
      'name': name.trim(),
      'category': category.trim(),
      'description': description.trim(),
      'image': image,
      'purchase_paise': parseMoney(purchase),
      'selling_paise': parseMoney(price),
      'minimum_stock': parseUnits(minimum, allowZero: true),
      'updated_at': now,
    };
    final db = await AppDatabase.open();
    await db.transaction((txn) async {
      if (product != null) {
        final count = await txn.update(
          'products',
          fields,
          where: 'product_id=? AND user_id=? AND archived=0',
          whereArgs: [product.id, owner],
        );
        if (count != 1) throw const AccountError('Product unavailable.');
      } else {
        final stock = parseUnits(opening, allowZero: true);
        final seq =
            Sqflite.firstIntValue(
              await txn.rawQuery(
                'SELECT COUNT(*) FROM products WHERE user_id=?',
                [owner],
              ),
            )! +
            1;
        final id = await txn.insert('products', {
          ...fields,
          'user_id': owner,
          'product_code': 'PRD-${seq.toString().padLeft(4, '0')}',
          'current_stock': stock,
          'created_at': now,
        });
        if (stock > 0)
          await _movement(txn, id, stock, 'opening', '', now, null);
      }
    });
    refresh();
  }

  static Future<void> archive(int productId) async {
    final owner = _owner;
    final db = await AppDatabase.open();
    final count = await db.update(
      'products',
      {'archived': 1, 'updated_at': DateTime.now().millisecondsSinceEpoch},
      where: 'user_id=? AND product_id=? AND archived=0',
      whereArgs: [owner, productId],
    );
    if (count != 1) throw const AccountError('Product unavailable.');
    refresh();
  }

  static Future<int> changeStock(
    int productId,
    int delta,
    String note, {
    int? salePrice,
  }) async {
    final owner = _owner;
    if (delta == 0 || (salePrice != null && (salePrice < 0 || delta >= 0)))
      throw const AccountError('Invalid quantity or price.');
    final db = await AppDatabase.open();
    final balance = await db.transaction((txn) async {
      final rows = await txn.query(
        'products',
        columns: ['name', 'current_stock'],
        where: 'product_id=? AND user_id=? AND archived=0',
        whereArgs: [productId, owner],
      );
      if (rows.isEmpty) throw const AccountError('Product unavailable.');
      final previous = rows.first['current_stock'] as int;
      final next = previous + delta;
      if (next < 0) throw AccountError('Only $previous units available.');
      if (next > 99999999)
        throw const AccountError('Stock exceeds the supported quantity.');
      if (salePrice != null && salePrice * (-delta) > 9007199254740991)
        throw const AccountError('Sale amount is too large.');
      final now = DateTime.now().millisecondsSinceEpoch;
      int? saleId;
      if (salePrice != null) {
        saleId = await txn.insert('sales', {
          'product_id': productId,
          'product_name': rows.first['name'],
          'quantity': -delta,
          'unit_paise': salePrice,
          'note': note.trim(),
          'sold_at': now,
        });
      }
      await txn.update(
        'products',
        {'current_stock': next, 'updated_at': now},
        where: 'product_id=?',
        whereArgs: [productId],
      );
      await _movement(
        txn,
        productId,
        delta,
        saleId != null
            ? 'sale'
            : delta > 0
            ? 'restock'
            : 'reduction',
        note,
        now,
        saleId,
      );
      return next;
    });
    refresh();
    return balance;
  }

  static Future<int> _movement(
    Transaction txn,
    int id,
    int delta,
    String reason,
    String note,
    int now,
    int? saleId,
  ) => txn.insert('stock_movements', {
    'product_id': id,
    'quantity_change': delta,
    'reason': reason,
    'note': note.trim(),
    'created_at': now,
    'sale_id': saleId,
  });
}
