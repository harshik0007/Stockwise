import '../authentication/account_action.dart';
import '../data/repositories/user_repository.dart';
import '../widgets/inventory_view.dart';
import 'package:flutter/material.dart';
import '../resources/app_colors.dart';
import '../resources/app_strings.dart';
import '../resources/app_text_size.dart';

class RecordSalesScreen extends StatefulWidget {
  const RecordSalesScreen({super.key});

  @override
  State<RecordSalesScreen> createState() => _RecordSalesScreenState();
}

class _RecordSalesScreenState extends State<RecordSalesScreen>
    with AccountAction<RecordSalesScreen> {
  int? selectedProduct;
  final quantityController = TextEditingController();
  final sellingPriceController = TextEditingController();
  final noteController = TextEditingController();
  double totalAmount = 0;

  @override
  void dispose() {
    quantityController.dispose();
    sellingPriceController.dispose();
    noteController.dispose();
    super.dispose();
  }

  void _updateTotalAmount() {
    final quantity = int.tryParse(quantityController.text) ?? 0;
    final price = double.tryParse(sellingPriceController.text) ?? 0;
    setState(() => totalAmount = quantity * price);
  }

  @override
  Widget build(BuildContext context) => InventoryView(builder: _content);
  Widget _content(BuildContext context, Inventory data) {
    final p = data.product(selectedProduct);
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,

      // TOP BAR
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back, size: 30),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: Text(
          AppStrings.recordSalesTitle,
          style: TextStyle(
            fontSize: AppSizes.title,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(30, 24, 30, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // PRODUCT
                  _buildLabel(AppStrings.product),

                  const SizedBox(height: 5),

                  DropdownButtonFormField<int>(
                    isExpanded: true,
                    value: p?.id,
                    decoration: _inputDecoration(AppStrings.selectProduct),
                    icon: const Icon(Icons.keyboard_arrow_down, size: 20),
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
                        sellingPriceController.text = amount(
                          data.product(value)?.price ?? 0,
                        );
                        _updateTotalAmount();
                      });
                    },
                  ),

                  const SizedBox(height: 10),

                  _buildProductInfo(p),

                  const SizedBox(height: 10),

                  // QUANTITY SOLD
                  _buildLabel(AppStrings.quantitySold),

                  const SizedBox(height: 5),

                  _buildTextField(
                    hintText: AppStrings.enterQuantity,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    controller: quantityController,
                    onChanged: (_) => _updateTotalAmount(),
                  ),

                  const SizedBox(height: 10),

                  // SELLING PRICE
                  _buildLabel(AppStrings.sellingPrice),

                  const SizedBox(height: 5),

                  _buildTextField(
                    hintText: AppStrings.enterSellingPrice,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    controller: sellingPriceController,
                    onChanged: (_) => _updateTotalAmount(),
                  ),

                  const SizedBox(height: 10),

                  // TOTAL AMOUNT
                  _buildTotalAmount(),

                  const SizedBox(height: 10),

                  // NOTE
                  _buildLabel(AppStrings.noteOptional),

                  const SizedBox(height: 5),

                  _buildTextField(
                    hintText: AppStrings.productNote,
                    controller: noteController,
                  ),

                  const SizedBox(height: 18),

                  // RECORD SALE BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 46,
                    child: ElevatedButton(
                      onPressed: working
                          ? null
                          : () => perform(() async {
                              if (p == null) {
                                message('Select a product first.');
                                return;
                              }
                              final quantity = parseUnits(
                                quantityController.text,
                              );
                              final remaining =
                                  await InventoryRepository.changeStock(
                                    p.id,
                                    -quantity,
                                    noteController.text,
                                    salePrice: parseMoney(
                                      sellingPriceController.text,
                                    ),
                                  );
                              if (!mounted) return;
                              final warn =
                                  UserRepository.current!.notifications &&
                                  remaining <= p.minimum;
                              message(
                                'Sale recorded. ${warn ? "Low stock: " : ""}$remaining units left.',
                              );
                              Navigator.pop(context);
                            }),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        foregroundColor: Colors.white,
                        elevation: 4,
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        AppStrings.recordSale,
                        style: TextStyle(
                          fontSize: AppSizes.small,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // BOTTOM NAVIGATION
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: AppSizes.extraSmall,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  InputDecoration _inputDecoration(String hintText) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(fontSize: 10, color: Colors.black),
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(7),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(7),
        borderSide: BorderSide(color: AppColors.primaryColor),
      ),
    );
  }

  Widget _buildTextField({
    required String hintText,
    TextInputType? keyboardType,
    TextEditingController? controller,
    ValueChanged<String>? onChanged,
  }) {
    return SizedBox(
      height: 36,
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        onChanged: onChanged,
        decoration: _inputDecoration(hintText),
      ),
    );
  }

  Widget _buildProductInfo(Product? p) {
    final productCode = p?.code ?? '-';
    final currentStock = p?.stock.toString() ?? '-';
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Column(
        children: [
          _buildInfoRow(AppStrings.productCode, productCode),
          const SizedBox(height: 5),
          _buildInfoRow(AppStrings.currentStock, currentStock),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 11)),
        Text(value, style: const TextStyle(fontSize: 11)),
      ],
    );
  }

  Widget _buildTotalAmount() {
    return Container(
      height: 36,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            AppStrings.totalAmount,
            style: TextStyle(
              fontSize: AppSizes.extraSmall,
              fontWeight: FontWeight.bold,
            ),
          ),

          Text(
            '₹${totalAmount.toStringAsFixed(2)}',
            style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
