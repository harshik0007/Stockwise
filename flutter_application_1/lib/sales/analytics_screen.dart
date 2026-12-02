import '../widgets/inventory_view.dart';
import 'package:flutter/material.dart';
import '../resources/app_colors.dart';
import '../resources/app_strings.dart';
import '../resources/app_text_size.dart';
import '../widgets/simple_bar_chart.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key, this.initial});
  final DateTime? initial;

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  late DateTime startMonth = monthOf(widget.initial ?? DateTime.now());
  late DateTime endMonth = startMonth;
  bool leastFirst = false;
  @override
  Widget build(BuildContext context) => InventoryView(builder: _content);
  Widget _content(BuildContext context, Inventory data) {
    final next = DateTime(endMonth.year, endMonth.month + 1);
    final previous = DateTime(endMonth.year, endMonth.month - 1);
    final ranged = data.between(startMonth, next);
    final ranked = data.rankProducts(ranged, leastFirst: leastFirst);
    final single = startMonth == endMonth;
    final count = single
        ? (DateTime(next.year, next.month, 0).day + 6) ~/ 7
        : 12 * (endMonth.year - startMonth.year) +
              endMonth.month -
              startMonth.month +
              1;
    final totals = List<int>.filled(count, 0);
    for (final sale in ranged) {
      final i = single
          ? (sale.date.day - 1) ~/ 7
          : (sale.date.year - startMonth.year) * 12 +
                sale.date.month -
                startMonth.month;
      totals[i] += sale.total;
    }
    final labels = List.generate(
      count,
      (i) => single
          ? 'Week ${i + 1}'
          : monthLabel(DateTime(startMonth.year, startMonth.month + i)),
    );
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,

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
          AppStrings.analytics,
          style: TextStyle(
            fontSize: AppSizes.title,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 14, 22, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // START MONTH
            _buildMonthDropdown(
              months: data.months,
              label: AppStrings.startMonth,
              value: startMonth,
              onChanged: (value) {
                if (value == null) return;

                setState(() {
                  startMonth = value;
                  if (endMonth.isBefore(value)) endMonth = value;
                });
              },
            ),

            const SizedBox(height: 8),

            // END MONTH
            _buildMonthDropdown(
              months: data.months
                  .where((d) => !d.isBefore(startMonth))
                  .toList(),
              label: AppStrings.endMonth,
              value: endMonth,
              onChanged: (value) {
                if (value == null) return;

                setState(() {
                  endMonth = value;
                });
              },
            ),

            const SizedBox(height: 14),

            // SALES ANALYSIS CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 6),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 2),
                    child: Text(
                      AppStrings.salesAnalysis,
                      style: TextStyle(
                        fontSize: AppSizes.small,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 4),

                  if (ranged.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(20),
                      child: Text('No sales in this period.'),
                    )
                  else
                    LayoutBuilder(
                      builder: (context, box) => SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: SizedBox(
                          width: (labels.length * 64.0 + 40)
                              .clamp(box.maxWidth, double.infinity)
                              .toDouble(),
                          child: SimpleBarChart(
                            values: totals.map((n) => n / 100).toList(),
                            labels: labels,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // TOTAL SALES
            Center(
              child: Container(
                width: 138,
                height: 36,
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
                    '${AppStrings.totalSales} = ${money(data.revenue(startMonth, next))}',
                    style: TextStyle(
                      fontSize: 10,
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // SALES COMPARISON
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 14),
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.salesComparison,
                    style: TextStyle(
                      fontSize: AppSizes.small,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    '${monthLabel(endMonth)}     ${money(data.revenue(endMonth, next))}',
                    style: TextStyle(
                      fontSize: AppSizes.extraSmall,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    '${monthLabel(previous)}     ${money(data.revenue(previous, endMonth))}',
                    style: TextStyle(
                      fontSize: AppSizes.extraSmall,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Product sales',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Most sold')),
                ButtonSegment(value: true, label: Text('Least sold')),
              ],
              selected: {leastFirst},
              onSelectionChanged: (selection) {
                setState(() => leastFirst = selection.single);
              },
            ),
            if (ranked.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text('No products to rank.'),
              ),
            for (final product in ranked)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(product.name),
                subtitle: Text('${product.code} · ${product.units} units sold'),
                trailing: Text(money(product.revenue)),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthDropdown({
    required String label,
    required List<DateTime> months,
    required DateTime value,
    required ValueChanged<DateTime?> onChanged,
  }) {
    return DropdownButtonFormField<DateTime>(
      initialValue: value,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: const Icon(Icons.calendar_month_outlined, size: 18),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(7),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(7),
          borderSide: BorderSide(color: AppColors.primaryColor),
        ),
      ),
      icon: const Icon(Icons.keyboard_arrow_down, size: 22),
      items: months.map((month) {
        return DropdownMenuItem<DateTime>(
          value: month,
          child: Text(
            monthLabel(month),
            style: TextStyle(fontSize: AppSizes.extraSmall),
          ),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}
