import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../data/email_verification.dart';
import '../data/models/inventory.dart';
import '../data/repositories/inventory_repository.dart';
export '../data/models/inventory.dart';
export '../data/repositories/inventory_repository.dart';

class InventoryView extends StatelessWidget {
  const InventoryView({super.key, required this.builder});
  final Widget Function(BuildContext, Inventory) builder;
  @override
  Widget build(BuildContext context) => ValueListenableBuilder<int>(
    valueListenable: InventoryRepository.revision,
    builder: (context, revision, _) => FutureBuilder<Inventory>(
      future: InventoryRepository.load(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          final error = snapshot.error;
          return Scaffold(
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      error is AccountError
                          ? error.message
                          : 'Could not load inventory.',
                      textAlign: TextAlign.center,
                    ),
                    TextButton(
                      onPressed: InventoryRepository.refresh,
                      child: const Text('Retry'),
                    ),
                    if (kDebugMode && error is! AccountError)
                      TextButton(
                        onPressed: () => showDialog<void>(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: const Text('Inventory error details'),
                            content: SingleChildScrollView(
                              child: SelectableText(error.toString()),
                            ),
                          ),
                        ),
                        child: const Text('Error details'),
                      ),
                  ],
                ),
              ),
            ),
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        return builder(context, snapshot.requireData);
      },
    ),
  );
}

class ProductPhoto extends StatelessWidget {
  const ProductPhoto(
    this.product, {
    super.key,
    required this.width,
    required this.height,
  });
  final Product product;
  final double width, height;
  @override
  Widget build(BuildContext context) {
    final placeholder = SizedBox(
      width: width,
      height: height,
      child: const Icon(Icons.image_outlined),
    );
    return product.image == null
        ? placeholder
        : Image.memory(
            product.image!,
            width: width,
            height: height,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => placeholder,
          );
  }
}
