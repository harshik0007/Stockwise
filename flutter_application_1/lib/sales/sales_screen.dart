import '../widgets/inventory_view.dart';
import 'package:flutter/material.dart';

import '../resources/app_colors.dart';
import '../resources/app_strings.dart';
import '../resources/app_text_size.dart';
import 'analytics_screen.dart';
import 'record_sales_screen.dart';

<<<<<<< HEAD
class SalesScreen extends StatefulWidget {
=======
import 'analytics_screen.dart';
import 'record_sales_screen.dart';

class SalesScreen extends StatelessWidget {
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
  const SalesScreen({super.key});

  @override
  State<SalesScreen> createState() => _SalesState();
}

class _SalesState extends State<SalesScreen> {
  DateTime month = monthOf(DateTime.now());
  @override
  Widget build(BuildContext context) => InventoryView(builder: _content);
  Widget _content(BuildContext context, Inventory data) {
    final next = DateTime(month.year, month.month + 1);
    final rows = data.between(month, next);
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,

      // TOP BAR
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
<<<<<<< HEAD

        // leading: IconButton(
        //   icon: const Icon(Icons.arrow_back, size: 30),
        //   onPressed: () {
        //     Navigator.pop(context);
        //   },
        // ),
=======
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
        title: Text(
          AppStrings.sales,
          style: TextStyle(
            fontSize: AppSizes.title,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 10),
              child: Column(
                children: [
                  // RECORD SALES BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 38,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const RecordSalesScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFEAF0FF),
                        foregroundColor: AppColors.primaryColor,
                        elevation: 2,
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        AppStrings.recordSales,
                        style: TextStyle(
                          fontSize: AppSizes.small,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 9),

                  DropdownButtonFormField<DateTime>(
                    value: month,
                    decoration: const InputDecoration(
                      labelText: 'Sales month',
                      prefixIcon: Icon(Icons.calendar_month),
                    ),
                    items: data.months
                        .map(
                          (d) => DropdownMenuItem(
                            value: d,
                            child: Text(monthLabel(d)),
                          ),
                        )
                        .toList(),
                    onChanged: (d) {
                      if (d != null) setState(() => month = d);
                    },
                  ),
                  const SizedBox(height: 10),
<<<<<<< HEAD
                  Expanded(
                    child: rows.isEmpty
                        ? const Center(child: Text('No sales this month.'))
                        : ListView.separated(
                            itemCount: rows.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 8),
                            itemBuilder: (context, i) {
                              final s = rows[i];
                              return _buildSaleCard(
                                date: dayLabel(s.date),
                                productCode: s.code,
                                productName: s.name,
                                quantity: s.quantity.toString(),
                                amount: money(s.total),
                              );
                            },
                          ),
                  ),
=======

                  // SALE 1
                  _buildSaleCard(
                    date: '19 July 2026',
                    productCode: 'PRD-0002',
                    productName: AppStrings.jhumkha,
                    quantity: '5',
                    amount: 'Rs.1000',
                  ),

                  const SizedBox(height: 8),

                  // SALE 2
                  _buildSaleCard(
                    date: '19 July 2026',
                    productCode: 'PRD-0001',
                    productName: AppStrings.bengals,
                    quantity: '20',
                    amount: 'Rs.4000',
                  ),

                  const Spacer(),

>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
                  // TOTAL SALES + ANALYZE
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 34,
                          decoration: BoxDecoration(
                            color: const Color(0xFFEAF0FF),
                            borderRadius: BorderRadius.circular(7),
                            border: Border.all(color: Colors.grey.shade300),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.10),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Text(
                              '${AppStrings.totalSales}   ${money(data.revenue(month, next))}',
                              style: TextStyle(
                                color: AppColors.primaryColor,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      // ANALYZE BUTTON
                      SizedBox(
                        width: 82,
                        height: 34,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
<<<<<<< HEAD
                                builder: (_) => AnalyticsScreen(initial: month),
=======
                                builder: (_) => const AnalyticsScreen(),
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFEAF0FF),
                            foregroundColor: AppColors.primaryColor,
                            elevation: 2,
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(7),
                            ),
                          ),
                          child: Text(
                            AppStrings.analyze,
                            maxLines: 1,
                            softWrap: false,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
<<<<<<< HEAD

          // BOTTOM NAVIGATION
=======
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
        ],
      ),
    );
  }

  // =================================================
  // SALE CARD
  // =================================================

  Widget _buildSaleCard({
    required String date,
    required String productCode,
    required String productName,
    required String quantity,
    required String amount,
  }) {
    return Container(
      width: double.infinity,
<<<<<<< HEAD
      height: 74,
      padding: const EdgeInsets.fromLTRB(8, 7, 8, 6),
=======
      height: 78,
      padding: const EdgeInsets.fromLTRB(8, 6, 8, 5),
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // DATE + TOP QTY
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                date,
                style: TextStyle(fontSize: 9, color: Colors.grey.shade700),
              ),

              Text(
                '${AppStrings.qty}: $quantity',
                style: TextStyle(fontSize: 9, color: Colors.grey.shade700),
              ),
            ],
          ),

          const SizedBox(height: 1),

<<<<<<< HEAD
=======
          // PRODUCT CODE
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
          Text(
            '${AppStrings.productCode}: $productCode',
            style: TextStyle(fontSize: 8, color: Colors.grey.shade600),
          ),

<<<<<<< HEAD
          const SizedBox(height: 2),

          // PRODUCT
=======
          const SizedBox(height: 1),

          // PRODUCT NAME
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
          Text(
            productName,
            style: TextStyle(
              fontSize: AppSizes.extraSmall,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 1),

          // BOTTOM QTY + PRICE
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${AppStrings.qty}: $quantity',
                style: TextStyle(fontSize: 8, color: Colors.grey.shade600),
              ),

              Text(
                amount,
                style: TextStyle(
                  fontSize: 9,
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
