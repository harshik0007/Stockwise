import '../widgets/inventory_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/product/add_product.dart';
import 'package:flutter_application_1/product/price_range.dart';
import 'package:flutter_application_1/product/product_details1.dart';
import '../resources/app_strings.dart';

import '../resources/app_colors.dart';
import '../resources/app_text_size.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  // ==========================================================
  // SEARCH CONTROLLER
  // ==========================================================

  final TextEditingController searchController = TextEditingController();

  // ==========================================================
  // PRODUCT DATA
  // ==========================================================

  int sortOrder = 0;
  int range = 0;

  String searchText = '';

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) => InventoryView(builder: _content);
  Widget _content(BuildContext context, Inventory data) {
    // Filter products according to search
    final query = searchText.trim().toLowerCase();
    final filteredProducts = data.products
        .where(
          (p) =>
              p.matchesSearch(query) && PriceRangePage.includes(range, p.price),
        )
        .toList();
    if (sortOrder == 1)
      filteredProducts.sort(
        (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
      );
    if (sortOrder == 2)
      filteredProducts.sort((a, b) => a.price.compareTo(b.price));
    if (sortOrder == 3)
      filteredProducts.sort((a, b) => b.price.compareTo(a.price));

    return Scaffold(
      backgroundColor: Colors.white,

      // ======================================================
      // APP BAR
      // ======================================================
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,

        // leading: IconButton(
        //   icon: const Icon(Icons.arrow_back, size: 28),

        //   onPressed: () {
        //         Navigator.push(
        //           context,
        //           MaterialPageRoute(
        //             builder: (context) => const DashboardScreen(),
        //           ),
        //         );
        //       },
        // ),
        title: Text(
          'Products',

          style: TextStyle(
            fontSize: AppSizes.title,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          IconButton(
            icon: const Icon(Icons.add, size: 25),

            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddProductPage()),
              );
            },
          ),
        ],
      ),

      // ======================================================
      // BODY
      // ======================================================
      body: Column(
        children: [
          // ==================================================
          // SORT + PRICE RANGE
          // ==================================================
          SizedBox(
            height: 36,

            child: Row(
              children: [
                // SORT
                Expanded(
                  child: InkWell(
                    onTap: () {
                      _showSortOptions(context);
                    },

                    child: Container(
                      alignment: Alignment.center,

                      decoration: BoxDecoration(
                        border: Border(
                          right: BorderSide(color: Colors.grey.shade300),
                          bottom: BorderSide(color: Colors.grey.shade300),
                        ),
                      ),

                      child: const Text(
                        'Sort',

                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),

                // PRICE RANGE
                Expanded(
                  child: InkWell(
                    onTap: () {
                      _showPriceRange();
                    },

                    child: Container(
                      alignment: Alignment.center,

                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: Colors.grey.shade300),
                        ),
                      ),

                      child: const Text(
                        'Price Range',

                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ==================================================
          // SEARCH BAR
          // ==================================================
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 8),

            child: SizedBox(
              height: 34,

              child: TextField(
                controller: searchController,

                onChanged: (value) {
                  setState(() {
                    searchText = value;
                  });
                },

                decoration: InputDecoration(
                  hintText: 'Search by name, code, or category',

                  hintStyle: const TextStyle(fontSize: 12, color: Colors.grey),

                  prefixIcon: const Icon(Icons.search, size: 21),

                  suffixIcon: searchText.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close, size: 17),
                          onPressed: () {
                            searchController.clear();

                            setState(() {
                              searchText = '';
                            });
                          },
                        )
                      : null,

                  contentPadding: const EdgeInsets.symmetric(vertical: 5),

                  filled: true,
                  fillColor: Colors.white,

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),

                    borderSide: BorderSide(color: Colors.grey.shade500),
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),

                    borderSide: BorderSide(
                      color: AppColors.primaryColor,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ==================================================
          // PRODUCT LIST
          // ==================================================
          Expanded(
            child: filteredProducts.isEmpty
                ? const Center(
                    child: Text(
                      'No products found',
                      style: TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 2,
                    ),

                    itemCount: filteredProducts.length,

                    itemBuilder: (context, index) {
                      final product = filteredProducts[index];

                      return _buildProductCard(product);
                    },
                  ),
          ),
        ],
      ),
    );
  }
  // ==========================================================
  // PRODUCT CARD
  // ==========================================================

  Widget _buildProductCard(Product product) {
    return InkWell(
      // ======================================================
      // CLICK PRODUCT CARD
      // ======================================================
      onTap: () {
        Navigator.push(
          context,

          MaterialPageRoute(
            builder: (context) => ProductDetailsPage(productId: product.id),
          ),
        );
      },

      borderRadius: BorderRadius.circular(8),

      // ======================================================
      // PRODUCT CARD CONTAINER
      // ======================================================
      child: Container(
        height: 82,

        margin: const EdgeInsets.only(bottom: 10),

        padding: const EdgeInsets.all(5),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(8),

          border: Border.all(color: Colors.grey.shade300),
        ),

        child: Row(
          children: [
            // ==================================================
            // PRODUCT IMAGE
            // ==================================================
            ClipRRect(
              borderRadius: BorderRadius.circular(7),

              child: ProductPhoto(product, width: 56, height: 64),
            ),

            const SizedBox(width: 10),

            // ==================================================
            // PRODUCT INFORMATION
            // ==================================================
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    '${AppStrings.productCode}: ${product.code}',

                    style: const TextStyle(fontSize: 8, color: Colors.grey),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    'Product Name :- '
                    '${product.name}',

                    style: const TextStyle(
                      fontSize: 8,

                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    '${AppStrings.category}: ${product.category}',
                    style: const TextStyle(fontSize: 8),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    'Stock :- '
                    '${product.stock}',

                    style: const TextStyle(
                      fontSize: 8,

                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    'Unit price: ${money(product.price)}',

                    style: const TextStyle(
                      fontSize: 8,

                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // SORT OPTIONS
  // ==========================================================

  void _showSortOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,

      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              const Padding(
                padding: EdgeInsets.all(15),

                child: Text(
                  'Sort Products',

                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),

              ListTile(
                title: const Text('Name: A to Z'),

                onTap: () {
                  setState(() {
                    sortOrder = 1;
                  });

                  Navigator.pop(context);
                },
              ),

              ListTile(
                title: const Text('Price: Low to High'),

                onTap: () {
                  setState(() {
                    sortOrder = 2;
                  });

                  Navigator.pop(context);
                },
              ),

              ListTile(
                title: const Text('Price: High to Low'),

                onTap: () {
                  setState(() {
                    sortOrder = 3;
                  });

                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // ==========================================================
  // PRICE RANGE
  // ==========================================================

  Future<void> _showPriceRange() async {
    final value = await Navigator.push<int>(
      context,
      MaterialPageRoute(builder: (_) => PriceRangePage(initial: range)),
    );
    if (mounted && value != null) setState(() => range = value);
  }
}
