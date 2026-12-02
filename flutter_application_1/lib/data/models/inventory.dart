import 'dart:typed_data';
import '../email_verification.dart';

int parseMoney(String input) {
  final value = input.trim();
  if (!RegExp(r'^\d{1,8}(\.\d{1,2})?$').hasMatch(value)) {
    throw const AccountError('Enter a price with up to two decimal places.');
  }
  final parts = value.split('.');
  return int.parse(parts.first) * 100 +
      (parts.length == 1 ? 0 : int.parse(parts.last.padRight(2, '0')));
}

int parseUnits(String value, {bool allowZero = false}) {
  final units = int.tryParse(value.trim());
  if (units == null || units < (allowZero ? 0 : 1) || units > 99999999) {
    throw AccountError(
      allowZero
          ? 'Enter a non-negative whole quantity up to 99999999.'
          : 'Enter a whole quantity from 1 to 99999999.',
    );
  }
  return units;
}

String amount(int paise) =>
    (paise / 100).toStringAsFixed(paise % 100 == 0 ? 0 : 2);
String money(int paise) => '₹${amount(paise)}';
String monthLabel(DateTime d) =>
    '${const ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"][d.month - 1]} ${d.year}';
String dayLabel(DateTime d) => '${d.day} ${monthLabel(d)}';
DateTime monthOf(DateTime date) => DateTime(date.year, date.month);

class Product {
  Product.fromRow(Map<String, Object?> r)
    : id = r['product_id'] as int,
      code = r['product_code'] as String,
      name = r['name'] as String,
      category = r['category'] as String,
      description = r['description'] as String,
      image = r['image'] as Uint8List?,
      purchase = r['purchase_paise'] as int,
      price = r['selling_paise'] as int,
      stock = r['current_stock'] as int,
      minimum = r['minimum_stock'] as int,
      created = DateTime.fromMillisecondsSinceEpoch(r['created_at'] as int),
      updated = DateTime.fromMillisecondsSinceEpoch(r['updated_at'] as int);
  final int id, purchase, price, stock, minimum;
  final String code, name, category, description;
  final Uint8List? image;
  final DateTime created, updated;
  bool get low => stock <= minimum;

  bool matchesSearch(String query) =>
      name.toLowerCase().contains(query) ||
      code.toLowerCase().contains(query) ||
      category.toLowerCase().contains(query);
}

class Sale {
  Sale.fromRow(Map<String, Object?> r)
    : quantity = r['quantity'] as int,
      price = r['unit_paise'] as int,
      name = r['product_name'] as String,
      code = r['product_code'] as String,
      date = DateTime.fromMillisecondsSinceEpoch(r['sold_at'] as int);
  final int quantity, price;
  final String name, code;
  final DateTime date;
  int get total => quantity * price;
}

class StockMovement {
  StockMovement.fromRow(Map<String, Object?> row, this.balanceAfter)
    : quantity = row['quantity_change'] as int,
      reason = row['reason'] as String,
      note = row['note'] as String,
      date = DateTime.fromMillisecondsSinceEpoch(row['created_at'] as int);

  final int quantity, balanceAfter;
  final String reason, note;
  final DateTime date;
}

class ProductSales {
  ProductSales(this.code, this.name);

  final String code, name;
  int units = 0;
  int revenue = 0;
}

class Inventory {
  Inventory(this.products, this.sales);
  final List<Product> products;
  final List<Sale> sales;
  Product? product(int? id) => products.where((p) => p.id == id).firstOrNull;
  List<Product> get low => products.where((p) => p.low).toList();
  int get stock => products.fold(0, (n, p) => n + p.stock);
  Map<String, int> get categories {
    final totals = <String, int>{};
    for (final p in products) {
      totals.update(p.category, (n) => n + p.stock, ifAbsent: () => p.stock);
    }
    return totals;
  }

  List<Sale> between(DateTime start, DateTime endExclusive) => sales
      .where((s) => !s.date.isBefore(start) && s.date.isBefore(endExclusive))
      .toList();
  int revenue(DateTime start, DateTime endExclusive) =>
      between(start, endExclusive).fold(0, (n, s) => n + s.total);

  List<ProductSales> rankProducts(
    Iterable<Sale> period, {
    required bool leastFirst,
  }) {
    final totals = {
      for (final product in products)
        product.code: ProductSales(product.code, product.name),
    };
    for (final sale in period) {
      final row = totals.putIfAbsent(
        sale.code,
        () => ProductSales(sale.code, sale.name),
      );
      row.units += sale.quantity;
      row.revenue += sale.total;
    }
    return totals.values.toList()..sort((a, b) {
      final byUnits = a.units.compareTo(b.units);
      return byUnits == 0
          ? a.code.compareTo(b.code)
          : (leastFirst ? byUnits : -byUnits);
    });
  }

  List<DateTime> get months {
    final current = monthOf(DateTime.now());
    final oldest = sales.isEmpty ? current : monthOf(sales.last.date);
    final newest = sales.isEmpty ? current : monthOf(sales.first.date);
    final first = oldest.isBefore(current) ? oldest : current;
    final last = newest.isAfter(current) ? newest : current;
    return [
      for (var d = last; !d.isBefore(first); d = DateTime(d.year, d.month - 1))
        d,
    ];
  }
}
