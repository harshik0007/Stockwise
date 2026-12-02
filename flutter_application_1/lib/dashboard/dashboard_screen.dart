import '../product/product_details1.dart';
import '../widgets/inventory_view.dart';
import 'package:flutter/material.dart';

import '../resources/app_colors.dart';
import '../resources/app_strings.dart';
import '../resources/app_text_size.dart';
<<<<<<< HEAD
=======
import 'package:flutter_application_1/product/add_product.dart';
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
import 'package:flutter_application_1/sales/record_sales_screen.dart';
import 'package:flutter_application_1/stock/update_stock_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, this.onProductsTap});

  final VoidCallback? onProductsTap;

  @override
  Widget build(BuildContext context) => InventoryView(builder: _content);
  Widget _content(BuildContext context, Inventory data) {
    final now = DateTime.now();
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,

      body: SafeArea(
        child: Column(
          children: [
            // ==================================================
            // BLUE HEADER
            // ==================================================
            Container(
              width: double.infinity,
              height: 78,

              color: AppColors.primaryColor,

              alignment: Alignment.centerLeft,

              padding: const EdgeInsets.only(left: 32),

              child: Text(
                AppStrings.dashboard,

                style: TextStyle(
                  color: Colors.white,
                  fontSize: AppSizes.title,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // ==================================================
            // DASHBOARD CONTENT
            // ==================================================
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(32, 8, 32, 20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    // ==================================================
                    // GREETING
                    // ==================================================
                    const Text(
                      AppStrings.helloOwner,

                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF32159C),
                      ),
                    ),

                    const SizedBox(height: 2),

                    const Text(
                      AppStrings.businessOverview,

                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),

                    const SizedBox(height: 12),

                    // ==================================================
                    // STATISTICS CARDS
                    // ==================================================
                    Row(
                      children: [
                        Expanded(
                          child: _buildSummaryCard(
                            icon: Icons.shopping_basket,
                            iconColor: Colors.green,
                            value: data.products.length.toString(),
                            title: AppStrings.total,
                            subtitle: AppStrings.products,
                          ),
                        ),

                        const SizedBox(width: 8),

                        Expanded(
                          child: _buildSummaryCard(
                            icon: Icons.production_quantity_limits,
                            iconColor: Colors.blue,
                            value: data.stock.toString(),
                            title: AppStrings.total,
                            subtitle: AppStrings.stock,
                          ),
                        ),

                        const SizedBox(width: 8),

                        Expanded(
                          child: _buildSummaryCard(
                            icon: Icons.priority_high,
                            iconColor: Colors.orange,
                            value: data.low
                                .where((p) => p.stock > 0)
                                .length
                                .toString(),
                            title: AppStrings.lowStock,
                            subtitle: AppStrings.items,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    Row(
                      children: [
                        Expanded(
                          child: _buildSummaryCard(
                            icon: Icons.inventory_2_outlined,
                            iconColor: Colors.red,
<<<<<<< HEAD
                            value: data.products
                                .where((p) => p.stock == 0)
                                .length
                                .toString(),
=======
                            value: '2',
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
                            title: AppStrings.outOfStock,
                            subtitle: AppStrings.items,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _buildSummaryCard(
                            icon: Icons.currency_rupee,
                            iconColor: Colors.green,
<<<<<<< HEAD
                            value: money(
                              data.revenue(
                                monthOf(now),
                                DateTime(now.year, now.month + 1),
                              ),
                            ),
=======
                            value: '₹5,000',
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
                            title: AppStrings.totalSales,
                            subtitle: AppStrings.thisMonth,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Expanded(child: SizedBox.shrink()),
                      ],
                    ),

                    const SizedBox(height: 25),

                    // ==================================================
                    // QUICK ACTIONS
                    // ==================================================
                    const Text(
                      AppStrings.quickActions,

                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),

                    const SizedBox(height: 11),

                    Row(
                      children: [
                        Expanded(
                          child: _buildActionCard(
                            icon: Icons.inventory_2,
                            iconColor: Colors.orange,
                            title: AppStrings.products,
                            onTap: onProductsTap ?? () {},
                          ),
                        ),

                        const SizedBox(width: 8),

                        Expanded(
                          child: _buildActionCard(
                            icon: Icons.shopping_cart,
                            iconColor: Colors.green,
                            title: AppStrings.recordSale,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const RecordSalesScreen(),
                                ),
                              );
                            },
                          ),
                        ),

                        const SizedBox(width: 8),

                        Expanded(
                          child: _buildActionCard(
                            icon: Icons.inventory_2_outlined,
                            iconColor: Colors.blue,
                            title: AppStrings.updateStock,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const UpdateStockScreen(),
                                ),
                              );
<<<<<<< HEAD
=======
                            },
                          ),
                        ),

                        const SizedBox(width: 8),

                        Expanded(
                          child: _buildActionCard(
                            icon: Icons.add_box_outlined,
                            iconColor: Colors.orange,
                            title: AppStrings.addProduct,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const AddProductPage(),
                                ),
                              );
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
                            },
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    // ==================================================
                    // RECENT PRODUCTS HEADER
                    // ==================================================
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        const Text(
                          AppStrings.recentProducts,

                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: GestureDetector(
                            onTap: onProductsTap,
                            child: const Text(
                              AppStrings.viewAll,

                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.blue,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // ==================================================
                    // NO RECENT PRODUCTS
                    // ==================================================
                    if (data.products.isEmpty)
                      const Center(child: Text(AppStrings.noRecentProducts)),
                    for (final p in data.products.take(5))
                      ListTile(
                        leading: ProductPhoto(p, width: 40, height: 40),
                        title: Text(p.name),
                        subtitle: Text(p.code),
                        trailing: Text('${p.stock} units'),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProductDetailsPage(productId: p.id),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // SUMMARY CARD
  // ==========================================================

  Widget _buildSummaryCard({
    required IconData icon,
    required Color iconColor,
    required String value,
    required String title,
    required String subtitle,
  }) {
    return Container(
      height: 104,

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(10),

        border: Border.all(color: Colors.grey.shade500, width: 1),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Icon(icon, size: 31, color: iconColor),

          const SizedBox(height: 2),

          Text(
            value,

            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),

          Text(
            title,

            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),

          Text(
            subtitle,

            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // QUICK ACTION CARD
  // ==========================================================

  Widget _buildActionCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required VoidCallback onTap,
  }) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          height: 64,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey.shade500, width: 1),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 29, color: iconColor),
              const SizedBox(height: 2),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
