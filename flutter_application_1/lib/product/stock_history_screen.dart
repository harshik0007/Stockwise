import 'package:flutter/material.dart';

import '../widgets/inventory_view.dart';

class StockHistoryScreen extends StatefulWidget {
  const StockHistoryScreen({super.key, required this.product});

  final Product product;

  @override
  State<StockHistoryScreen> createState() => _StockHistoryScreenState();
}

class _StockHistoryScreenState extends State<StockHistoryScreen> {
  late var movements = InventoryRepository.stockHistory(widget.product.id);

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text('${widget.product.name} stock history')),
    body: FutureBuilder<List<StockMovement>>(
      future: movements,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: TextButton(
              onPressed: () => setState(() {
                movements = InventoryRepository.stockHistory(widget.product.id);
              }),
              child: const Text('Could not load history. Retry'),
            ),
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final rows = snapshot.requireData;
        if (rows.isEmpty) {
          return const Center(child: Text('No stock movements yet.'));
        }
        return ListView.separated(
          itemCount: rows.length,
          separatorBuilder: (_, _) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final row = rows[index];
            final reason = switch (row.reason) {
              'opening' => 'Opening stock',
              'restock' => 'Stock added',
              'reduction' => 'Stock removed',
              'sale' => 'Sale',
              _ => row.reason,
            };
            final time = TimeOfDay.fromDateTime(row.date).format(context);
            return ListTile(
              title: Text(reason),
              subtitle: Text(
                [
                  '${dayLabel(row.date)} · $time',
                  'Stock after: ${row.balanceAfter}',
                  if (row.note.isNotEmpty) row.note,
                ].join('\n'),
              ),
              trailing: Text('${row.quantity > 0 ? '+' : ''}${row.quantity}'),
            );
          },
        );
      },
    ),
  );
}
