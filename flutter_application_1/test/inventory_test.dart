import 'dart:io';
import 'dart:typed_data';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:flutter_application_1/data/database/app_database.dart';
import 'package:flutter_application_1/data/models/app_user.dart';
import 'package:flutter_application_1/data/models/inventory.dart';
import 'package:flutter_application_1/data/repositories/inventory_repository.dart';
import 'package:flutter_application_1/data/repositories/user_repository.dart';
import 'package:flutter_application_1/data/email_verification.dart';
import 'package:flutter_application_1/product/price_range.dart';

void main() {
  test('Signed-out inventory load reports an async account error', () async {
    final result = InventoryRepository.load();
    await expectLater(result, throwsA(isA<AccountError>()));
  });

  test('Upgrade, stock, sales, historical revenue and owner isolation', () async {
    final directory = await Directory.systemTemp.createTemp('stockwise-test-');
    databaseFactory = databaseFactoryFfiNoIsolate;
    final original = await databaseFactory.getDatabasesPath();
    await databaseFactory.setDatabasesPath(directory.path);
    addTearDown(() async {
      UserRepository.current = null;
      InventoryRepository.refresh();
      await (await AppDatabase.open()).close();
      await databaseFactory.setDatabasesPath(original);
      await directory.delete(recursive: true);
    });
    var db = await AppDatabase.open();
    Future<AppUser> owner(String name) async {
      final id = await db.insert('users', {
        'full_name': name,
        'username': name,
        'email': '$name@example.test',
        'email_verified': 1,
        'phone': '0',
        'shop_name': name,
        'location': '',
        'password_hash': 'fixture',
      });
      return AppUser.fromRow(
        (await db.query('users', where: 'user_id=?', whereArgs: [id])).single,
      );
    }

    final alice = await owner('Alice'), bob = await owner('Bob');
    // Reopen the account-only database exactly as an existing installation would.
    for (final table in ['stock_movements', 'sales', 'products']) {
      await db.execute('DROP TABLE $table');
    }
    await db.setVersion(1);
    await db.close();
    db = await AppDatabase.open();
    expect(await db.getVersion(), 3);
    expect((await db.query('users')).length, 2);
    UserRepository.current = alice;
    expect((await InventoryRepository.load()).products, isEmpty);
    Future<void> add(String opening) => InventoryRepository.saveProduct(
      name: 'Bangles',
      category: 'Jewellery',
      description: '',
      purchase: '80',
      price: '149.50',
      minimum: '10',
      opening: opening,
      image: Uint8List.fromList([1, 2, 3]),
    );
    await add('13');
    var data = await InventoryRepository.load();
    final product = data.products.single;
    expect(product.code, 'PRD-0001');
    expect(product.image, [1, 2, 3]);
    // Older builds saved full-resolution images that do not fit in an Android
    // SQLite cursor row. Exercise several chunks and a partial final chunk.
    final legacyPhoto = Uint8List(3 * 1024 * 1024 + 17);
    for (var i = 0; i < legacyPhoto.length; i++) {
      legacyPhoto[i] = i % 251;
    }
    await db.update(
      'products',
      {'image': legacyPhoto},
      where: 'product_id = ?',
      whereArgs: [product.id],
    );
    InventoryRepository.refresh();
    expect(
      (await InventoryRepository.load()).products.single.image,
      legacyPhoto,
    );
    // Simulate an incomplete inventory schema while preserving existing stock.
    await db.execute('DROP TABLE sales');
    await db.setVersion(2);
    await db.close();
    db = await AppDatabase.open();
    expect(await db.getVersion(), 3);
    expect((await db.query('users')).length, 2);
    expect((await db.query('products')).single['product_id'], product.id);
    expect((await db.query('stock_movements')).single['quantity_change'], 13);
    expect(await db.query('sales'), isEmpty);
    expect(
      await db.rawQuery(
        "SELECT name FROM sqlite_master WHERE name = 'sales_product_date'",
      ),
      isNotEmpty,
    );
    expect(product.matchesSearch('bangles'), isTrue);
    expect(product.matchesSearch('prd-0001'), isTrue);
    expect(product.matchesSearch('jewellery'), isTrue);
    expect(product.matchesSearch('watch'), isFalse);
    expect(data.categories, {'Jewellery': 13});
    expect(PriceRangePage.includes(2, product.price), isTrue);
    expect(PriceRangePage.includes(1, product.price), isFalse);
    expect(
      await InventoryRepository.changeStock(
        product.id,
        -3,
        'counter',
        salePrice: 14950,
      ),
      10,
    );
    data = await InventoryRepository.load();
    expect(data.low.single.id, product.id);
    expect(data.sales.single.total, 44850);
    expect(
      await InventoryRepository.changeStock(product.id, 2, 'delivery'),
      12,
    );
    expect(
      await InventoryRepository.changeStock(product.id, -1, 'damaged'),
      11,
    );
    await expectLater(
      InventoryRepository.changeStock(product.id, -12, '', salePrice: 14950),
      throwsA(isA<AccountError>()),
    );
    expect((await db.query('stock_movements')).length, 4);
    expect((await db.query('sales')).length, 1);
    final movements = await InventoryRepository.stockHistory(product.id);
    expect(movements.map((row) => row.quantity), [-1, 2, -3, 13]);
    expect(movements.map((row) => row.balanceAfter), [11, 12, 10, 13]);
    expect(movements.map((row) => row.reason), [
      'reduction',
      'restock',
      'sale',
      'opening',
    ]);
    await InventoryRepository.saveProduct(
      product: product,
      name: 'Gold bangles',
      category: product.category,
      description: 'updated',
      purchase: '90',
      price: '160',
      minimum: '10',
    );
    final edited = (await InventoryRepository.load()).products.single;
    expect(edited.name, 'Gold bangles');
    expect(edited.price, 16000);
    expect(edited.stock, 11);
    expect(edited.matchesSearch('gold'), isTrue);
    final june = DateTime(2026, 6, 30, 23, 59);
    await db.update('sales', {'sold_at': june.millisecondsSinceEpoch});
    await InventoryRepository.archive(product.id);
    data = await InventoryRepository.load();
    expect(data.products, isEmpty);
    expect(data.sales.single.name, 'Bangles');
    expect(data.revenue(DateTime(2026, 6), DateTime(2026, 7)), 44850);
    expect(data.revenue(DateTime(2026, 7), DateTime(2026, 8)), 0);
    await add('1');
    final newProduct = (await InventoryRepository.load()).products.single;
    expect(newProduct.code, 'PRD-0002');
    data = await InventoryRepository.load();
    final juneSales = data.between(DateTime(2026, 6), DateTime(2026, 7));
    final mostSold = data.rankProducts(juneSales, leastFirst: false);
    expect(mostSold.map((row) => row.units), [3, 0]);
    expect(mostSold.first.revenue, 44850);
    final leastSold = data.rankProducts(juneSales, leastFirst: true);
    expect(leastSold.map((row) => row.code), ['PRD-0002', 'PRD-0001']);
    UserRepository.current = bob;
    data = await InventoryRepository.load();
    expect(data.products, isEmpty);
    expect(data.sales, isEmpty);
    expect(await InventoryRepository.stockHistory(product.id), isEmpty);
    await expectLater(
      InventoryRepository.changeStock(newProduct.id, 1, ''),
      throwsA(isA<AccountError>()),
    );
    await add('0');
    expect((await InventoryRepository.load()).products.single.code, 'PRD-0001');
    expect(parseMoney('0.05'), 5);
    await expectLater(
      Future.sync(() => parseMoney('1.234')),
      throwsA(isA<AccountError>()),
    );

    FlutterSecureStorage.setMockInitialValues({});
    await UserRepository.reset(alice.email, 'OriginalPass123');
    await UserRepository.login(alice.username, 'OriginalPass123');
    await expectLater(
      UserRepository.changePassword(alice.email, 'WrongPass123', 'NewPass123'),
      throwsA(isA<AccountError>()),
    );
    await UserRepository.changePassword(
      alice.email,
      'OriginalPass123',
      'NewPass123',
    );
    await UserRepository.logout();
    await expectLater(
      UserRepository.login(alice.email, 'OriginalPass123'),
      throwsA(isA<AccountError>()),
    );
    await UserRepository.login(alice.email, 'NewPass123');
    expect(UserRepository.current?.id, alice.id);
    await UserRepository.logout();
  });
}
