import '../widgets/inventory_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/resources/app_colors.dart';
import 'package:flutter_application_1/resources/app_strings.dart';
import 'package:flutter_application_1/resources/app_text_size.dart';

import 'edit_product.dart';
import 'delete_product.dart';
import 'stock_history_screen.dart';

class ProductDetailsPage extends StatelessWidget {
  final int productId;
  const ProductDetailsPage({super.key, required this.productId});
  void goToProductScreen(BuildContext context) => Navigator.pop(context);
  void editProduct(BuildContext context, Product product) => Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => EditProductPage(product: product)),
  );
  Future<void> deleteProduct(BuildContext context) async {
    final deleted = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => DeleteProductPage(productId: productId),
      ),
    );
    if (context.mounted && deleted == true) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) => InventoryView(builder: _content);
  Widget _content(BuildContext context, Inventory data) {
    final p = data.product(productId);
    if (p == null)
      return const Scaffold(body: Center(child: Text('Product archived.')));
    return Scaffold(
      backgroundColor: AppColors.white,

      // =================================================
      // APP BAR
      // =================================================
      appBar: AppBar(
        backgroundColor: AppColors.primary,

        elevation: 0,

        toolbarHeight: AppSizes.appBarHeight,

        automaticallyImplyLeading: false,

        title: Row(
          children: [
            // ================= BACK BUTTON =================
            IconButton(
              onPressed: () {
                goToProductScreen(context);
              },

              padding: EdgeInsets.zero,

              icon: const Icon(
                Icons.arrow_back,

                color: AppColors.white,

                size: AppSizes.backIconSize,
              ),
            ),

            const SizedBox(width: AppSizes.titleSpacing),

            // ================= TITLE =================
            const Text(
              AppStrings.productDetails,

              style: TextStyle(
                color: AppColors.white,

                fontSize: AppSizes.appBarTitleSize,

                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),

      // =================================================
      // BODY
      // =================================================
      body: Column(
        children: [
          // =================================================
          // PRODUCT INFORMATION
          // =================================================
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.detailsHorizontalPadding,
              ),

              child: Column(
                children: [
                  // ================= IMAGE =================
                  const SizedBox(height: AppSizes.detailsTopSpacing),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(
                      AppSizes.productImageRadius,
                    ),

                    child: ProductPhoto(
                      p,
                      width: AppSizes.productImageWidth,
                      height: AppSizes.productImageHeight,
                    ),
                  ),

                  // ================= PRODUCT NAME =================
                  const SizedBox(height: AppSizes.productNameSpacing),

                  Text(
                    p.name,

                    style: TextStyle(
                      fontSize: AppSizes.productNameSize,

                      fontWeight: FontWeight.bold,

                      color: AppColors.black,
                    ),
                  ),

                  // ================= DETAILS =================
                  const SizedBox(height: AppSizes.detailsTopMargin),

                  detailRow(AppStrings.productCode, p.code),

                  // Category
                  detailRow(AppStrings.category, p.category),

                  detailRow(AppStrings.purchasePrice, money(p.purchase)),

                  detailRow(AppStrings.sellingPrice, money(p.price)),

                  detailRow(AppStrings.currentStock, p.stock.toString()),

                  detailRow(AppStrings.minimumStock, p.minimum.toString()),

                  detailRow(AppStrings.description, p.description),

                  detailRow(AppStrings.createdAt, dayLabel(p.created)),
                  detailRow(AppStrings.updatedAt, dayLabel(p.updated)),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.history),
                    label: const Text('Stock history'),
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (_) => StockHistoryScreen(product: p),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // =================================================
          // BUTTONS
          // =================================================
          Padding(
            padding: const EdgeInsets.only(left: 8, right: 8, bottom: 28),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                // ================= EDIT =================
                SizedBox(
                  width: AppSizes.buttonWidth,

                  height: AppSizes.buttonHeight,

                  child: ElevatedButton(
                    onPressed: () {
                      editProduct(context, p);
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,

                      foregroundColor: AppColors.white,

                      elevation: AppSizes.buttonElevation,

                      padding: EdgeInsets.zero,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppSizes.buttonRadius,
                        ),
                      ),
                    ),

                    child: const Text(
                      AppStrings.edit,

                      style: TextStyle(
                        fontSize: AppSizes.buttonTextSize,

                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                // ================= SPACE =================
                const SizedBox(width: AppSizes.buttonSpacing),

                // ================= DELETE =================
                SizedBox(
                  width: AppSizes.buttonWidth,

                  height: AppSizes.buttonHeight,

                  child: ElevatedButton(
                    onPressed: () {
                      deleteProduct(context);
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.red,

                      foregroundColor: AppColors.white,

                      elevation: AppSizes.buttonElevation,

                      padding: EdgeInsets.zero,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppSizes.buttonRadius,
                        ),
                      ),
                    ),

                    child: const Text(
                      AppStrings.delete,

                      style: TextStyle(
                        fontSize: AppSizes.buttonTextSize,

                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =================================================
  // DETAIL ROW
  // =================================================

  static Widget detailRow(String title, String value) {
    return SizedBox(
      height: AppSizes.detailRowHeight,

      child: Row(
        children: [
          // LEFT TEXT
          Expanded(
            child: Text(
              title,

              style: const TextStyle(
                fontSize: AppSizes.detailFontSize,

                color: AppColors.black,
              ),
            ),
          ),

          // RIGHT TEXT
          Text(
            value,

            style: const TextStyle(
              fontSize: AppSizes.detailFontSize,

              color: AppColors.black,
            ),
          ),
        ],
      ),
    );
  }
}
