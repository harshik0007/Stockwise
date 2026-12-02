import '../widgets/inventory_view.dart';
import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'package:flutter_application_1/product/add_product.dart';
import 'package:flutter_application_1/product/price_range.dart';
import 'package:flutter_application_1/product/product_details1.dart';
import '../resources/app_strings.dart';
=======

import 'package:flutter_application_1/product/add_product.dart';
import 'package:flutter_application_1/product/price_range.dart';
import 'package:flutter_application_1/product/product_details1.dart';
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238

import '../resources/app_colors.dart';
import '../resources/app_images.dart';
import '../resources/app_strings.dart';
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

<<<<<<< HEAD
  int sortOrder = 0;
  int range = 0;
=======
  final List<Map<String, dynamic>> products = [
    {
      'code': 'PRD-0001',
      'name': 'Bangles',
      'category': 'Bangles',
      'purchasePrice': '₹80',
      'price': '149',
      'stock': '1000',
      'minimumStock': '100',
      'description': 'Golden bangles',
      'image': AppImages.bangle,
    },
    {
      'code': 'PRD-0002',
      'name': 'Jhumkha',
      'category': 'Jhumkha',
      'purchasePrice': '₹109',
      'price': '149',
      'stock': '500',
      'minimumStock': '100',
      'description': 'Golden Jhumkha',
      'image': AppImages.jumka,
    },
  ];
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238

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
    final filteredProducts = data.products
        .where(
          (p) =>
              p.name.toLowerCase().contains(searchText.toLowerCase()) &&
              PriceRangePage.includes(range, p.price),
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

<<<<<<< HEAD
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
=======
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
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
<<<<<<< HEAD
                        'Price Range',

=======
                        'Prize Range',
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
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
                  hintText: 'Search here...',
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
<<<<<<< HEAD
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
=======

  // ==========================================================
  // PRODUCT CARD
  // ==========================================================

  Widget _buildProductCard(Map<String, dynamic> product) {
    return InkWell(
      // ======================================================
      // CLICK PRODUCT CARD
      // ======================================================
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailsPage(
              productName: product['name'].toString(),
              productCode: product['code'].toString(),
              category: product['category'].toString(),
              purchasePrice: product['purchasePrice'].toString(),
              sellingPrice: product['price'].toString(),
              stock: product['stock'].toString(),
              minimumStock: product['minimumStock'].toString(),
              description: product['description'].toString(),
              image: product['image'].toString(),
            ),
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
          ),
        );
      },

      borderRadius: BorderRadius.circular(8),

      // ======================================================
      // PRODUCT CARD CONTAINER
      // ======================================================
      child: Container(
        height: 82,
<<<<<<< HEAD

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

=======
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
              child: Image.asset(
                product['image'].toString(),
                width: 56,
                height: 64,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 56,
                    height: 64,
                    color: Colors.grey.shade200,
                    child: const Icon(
                      Icons.image_outlined,
                      color: Colors.grey,
                      size: 30,
                    ),
                  );
                },
              ),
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
                    '${AppStrings.productCode}: ${product['code']}',
                    style: const TextStyle(fontSize: 8, color: Colors.grey),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    'Product Name :- ${product['name']}',
                    style: const TextStyle(
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    '${AppStrings.category}: ${product['category']}',
                    style: const TextStyle(fontSize: 8),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    'Stock :- ${product['stock']}',
                    style: const TextStyle(
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    'One piece price:- ₹${product['price']}',
                    style: const TextStyle(
                      fontSize: 8,
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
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

<<<<<<< HEAD
  Future<void> _showPriceRange() async {
    final value = await Navigator.push<int>(
      context,
      MaterialPageRoute(builder: (_) => PriceRangePage(initial: range)),
    );
    if (mounted && value != null) setState(() => range = value);
=======
  void _showPriceRange() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PriceRangePage()),
    );
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
  }
}
