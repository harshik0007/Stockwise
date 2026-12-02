import '../authentication/account_action.dart';
import '../data/repositories/user_repository.dart';
import '../widgets/inventory_view.dart';
import 'package:flutter/material.dart';
import '../resources/app_colors.dart';
import '../resources/app_strings.dart';
import '../resources/app_text_size.dart';

class UpdateStockScreen extends StatefulWidget {
  const UpdateStockScreen({super.key, this.productId});
  final int? productId;

  @override
  State<UpdateStockScreen> createState() => _UpdateStockScreenState();
}

class _UpdateStockScreenState extends State<UpdateStockScreen>
    with AccountAction<UpdateStockScreen> {
  late int? selectedProduct = widget.productId;
  final quantityController = TextEditingController(),
      noteController = TextEditingController();
  @override
  void dispose() {
    quantityController.dispose();
    noteController.dispose();
    super.dispose();
  }

  bool addStock = true;

  @override
  Widget build(BuildContext context) => InventoryView(builder: _content);
  Widget _content(BuildContext context, Inventory data) {
    final p = data.product(selectedProduct);
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,

      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          AppStrings.updateStock,
          style: TextStyle(
            fontSize: AppSizes.title,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(38, 30, 38, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product
            Text(
              AppStrings.product,
              style: TextStyle(
                fontSize: AppSizes.small,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            DropdownButtonFormField<int>(
              isExpanded: true,
              value: p?.id,
              decoration: InputDecoration(
                hintText: AppStrings.selectProduct,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              items: data.products
                  .map(
                    (p) => DropdownMenuItem<int>(
                      value: p.id,
                      child: Text(
                        '${p.name} (${p.code})',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedProduct = value;
                });
              },
            ),

            const SizedBox(height: 16),

            // Stock information
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.primaryColor, width: 2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppStrings.currentStock,
                        style: TextStyle(
                          fontSize: AppSizes.small,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        p?.stock.toString() ?? '-',
                        style: TextStyle(
                          fontSize: AppSizes.body,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppStrings.productCode,
                        style: TextStyle(
                          fontSize: AppSizes.small,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        p?.code ?? '-',
                        style: TextStyle(
                          fontSize: AppSizes.body,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppStrings.minimumStock,
                        style: TextStyle(
                          fontSize: AppSizes.small,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        p?.minimum.toString() ?? '-',
                        style: TextStyle(
                          fontSize: AppSizes.body,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Action Type
            Text(
              AppStrings.actionType,
              style: TextStyle(
                fontSize: AppSizes.small,
                fontWeight: FontWeight.bold,
              ),
            ),

            RadioListTile<bool>(
              contentPadding: EdgeInsets.zero,
              title: Text(AppStrings.addStock),
              value: true,
              groupValue: addStock,
              onChanged: (value) {
                setState(() {
                  addStock = value!;
                });
              },
            ),

            RadioListTile<bool>(
              contentPadding: EdgeInsets.zero,
              title: Text(AppStrings.reduceStock),
              value: false,
              groupValue: addStock,
              onChanged: (value) {
                setState(() {
                  addStock = value!;
                });
              },
            ),

            // Quantity
            Text(
              AppStrings.quantity,
              style: TextStyle(
                fontSize: AppSizes.small,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            TextField(
              controller: quantityController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: AppStrings.enterQuantity,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Note
            Text(
              AppStrings.noteOptional,
              style: TextStyle(
                fontSize: AppSizes.small,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            TextField(
              controller: noteController,
              maxLines: 1,
              decoration: InputDecoration(
                hintText: AppStrings.enterNote,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Update Stock button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: working
                    ? null
                    : () => perform(() async {
                        if (p == null) {
                          message('Select a product first.');
                          return;
                        }
                        final quantity = parseUnits(quantityController.text);
                        final remaining = await InventoryRepository.changeStock(
                          p.id,
                          addStock ? quantity : -quantity,
                          noteController.text,
                        );
                        if (!mounted) return;
                        final warn =
                            UserRepository.current!.notifications &&
                            remaining <= p.minimum;
                        message(
                          'Stock updated. ${warn ? "Low stock: " : ""}$remaining units left.',
                        );
                        Navigator.pop(context);
                      }),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  AppStrings.updateStock,
                  style: TextStyle(
                    fontSize: AppSizes.body,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
