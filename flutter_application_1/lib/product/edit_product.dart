import '../widgets/inventory_view.dart';
import '../authentication/account_action.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/resources/app_colors.dart';
import 'package:flutter_application_1/resources/app_strings.dart';
import 'package:flutter_application_1/resources/app_text_size.dart';

import 'package:image_picker/image_picker.dart';

class EditProductPage extends StatefulWidget {
  const EditProductPage({super.key, required this.product});
  final Product product;

  @override
  State<EditProductPage> createState() => _EditProductPageState();
}

class _EditProductPageState extends State<EditProductPage>
    with AccountAction<EditProductPage> {
  // =================================================
  // FORM KEY
  // =================================================

  final _formKey = GlobalKey<FormState>();

  // =================================================
  // CONTROLLERS
  // =================================================

  late final productNameController = TextEditingController(
    text: widget.product.name,
  );

  late final productCodeController = TextEditingController(
    text: widget.product.code,
  );

  late final categoryController = TextEditingController(
    text: widget.product.category,
  );

  late final purchasePriceController = TextEditingController(
    text: amount(widget.product.purchase),
  );

  late final sellingPriceController = TextEditingController(
    text: amount(widget.product.price),
  );

  late final minimumStockController = TextEditingController(
    text: widget.product.minimum.toString(),
  );

  late final descriptionController = TextEditingController(
    text: widget.product.description,
  );

  late XFile? productImage = widget.product.image == null
      ? null
      : XFile.fromData(widget.product.image!, name: 'Product photo');

  Future<void> _pickProductImage() async {
    final selectedImage = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (selectedImage != null && mounted) {
      setState(() => productImage = selectedImage);
    }
  }

  @override
  void dispose() {
    productNameController.dispose();
    productCodeController.dispose();
    categoryController.dispose();
    purchasePriceController.dispose();
    sellingPriceController.dispose();
    minimumStockController.dispose();
    descriptionController.dispose();

    super.dispose();
  }

  // =================================================
  // BACK TO PRODUCT SCREEN
  // =================================================

  void goToProductScreen() {
    Navigator.pop(context);
  }

  // =================================================
  // REQUIRED VALIDATION
  // =================================================

  String? requiredValidation(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }

    return null;
  }

  // =================================================
  // PRICE VALIDATION
  // =================================================

  String? priceValidation(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }

    final price = double.tryParse(value.replaceAll('₹', '').trim());

    if (price == null) {
      return 'Enter a valid price';
    }

    if (price < 0) {
      return 'Price cannot be negative';
    }

    return null;
  }

  // =================================================
  // STOCK VALIDATION
  // =================================================

  String? stockValidation(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }

    final stock = int.tryParse(value.trim());

    if (stock == null) {
      return 'Enter a valid whole number';
    }

    if (stock < 0) {
      return 'Stock cannot be negative';
    }

    return null;
  }

  // =================================================
  // UPDATE PRODUCT
  // =================================================

  Future<void> updateProduct() => perform(() async {
    if (!_formKey.currentState!.validate()) return;
    await InventoryRepository.saveProduct(
      product: widget.product,
      name: productNameController.text,
      category: categoryController.text,
      description: descriptionController.text,
      purchase: purchasePriceController.text,
      price: sellingPriceController.text,
      minimum: minimumStockController.text,
      image: await productImage?.readAsBytes(),
    );
    if (!mounted) return;
    message(AppStrings.updatedSuccessfully);
    Navigator.pop(context);
  });

  Widget productField({
    required String label,
    required TextEditingController controller,
    String? Function(String?)? validator,
    TextInputType keyboardType = TextInputType.text,
    bool readOnly = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: AppSizes.labelSize,
            fontWeight: FontWeight.bold,
            color: AppColors.black,
          ),
        ),

        const SizedBox(height: AppSizes.labelSpacing),

        TextFormField(
          controller: controller,
          readOnly: readOnly,

          keyboardType: keyboardType,

          validator: validator,

          style: const TextStyle(
            fontSize: AppSizes.inputTextSize,
            color: AppColors.black,
          ),

          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 5,
            ),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.inputRadius),
              borderSide: const BorderSide(color: AppColors.border),
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.inputRadius),
              borderSide: const BorderSide(color: AppColors.border),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.inputRadius),
              borderSide: const BorderSide(color: AppColors.primary),
            ),

            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.inputRadius),
              borderSide: const BorderSide(color: Colors.red),
            ),

            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.inputRadius),
              borderSide: const BorderSide(color: Colors.red),
            ),

            errorStyle: const TextStyle(fontSize: 8, color: Colors.red),
          ),
        ),

        const SizedBox(height: AppSizes.fieldSpacing),
      ],
    );
  }

  // =================================================
  // BUILD
  // =================================================

  @override
  Widget build(BuildContext context) {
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
            IconButton(
              onPressed: goToProductScreen,
              padding: EdgeInsets.zero,

              icon: const Icon(
                Icons.arrow_back,
                color: AppColors.white,
                size: AppSizes.backIconSize,
              ),
            ),

            const SizedBox(width: AppSizes.titleSpacing),

            const Text(
              AppStrings.editProduct,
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
      // FORM
      // =================================================
      body: Form(
        key: _formKey,

        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSizes.pageHorizontalPadding,
            AppSizes.pageTopPadding,
            AppSizes.pageHorizontalPadding,
            12,
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const Text(
                AppStrings.productImage,
                style: TextStyle(
                  fontSize: AppSizes.labelSize,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppSizes.labelSpacing),
              _buildProductImageField(),
              const SizedBox(height: AppSizes.fieldSpacing),

              productField(
                label: AppStrings.productCode,
                controller: productCodeController,
                readOnly: true,
              ),

              // PRODUCT NAME
              productField(
                label: AppStrings.productName,
                controller: productNameController,

                validator: (value) {
                  return requiredValidation(value, 'Product name');
                },
              ),

              // CATEGORY
              productField(
                label: AppStrings.category,
                controller: categoryController,

                validator: (value) {
                  return requiredValidation(value, 'Category');
                },
              ),

              // DESCRIPTION
              productField(
                label: AppStrings.description,
                controller: descriptionController,
                validator: (_) => null,
              ),

              // PURCHASE PRICE
              productField(
                label: AppStrings.purchasePrice,
                controller: purchasePriceController,

                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),

                validator: (value) {
                  return priceValidation(value, 'Purchase price');
                },
              ),

              // SELLING PRICE
              productField(
                label: AppStrings.sellingPrice,
                controller: sellingPriceController,

                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),

                validator: (value) {
                  return priceValidation(value, 'Selling price');
                },
              ),

              // MINIMUM STOCK
              productField(
                label: AppStrings.minimumStock,
                controller: minimumStockController,

                keyboardType: TextInputType.number,

                validator: (value) {
                  return stockValidation(value, 'Minimum stock');
                },
              ),

              const SizedBox(height: 10),

              // =================================================
              // UPDATE BUTTON
              // =================================================
              SizedBox(
                width: double.infinity,
                height: AppSizes.saveButtonHeight,

                child: ElevatedButton(
                  onPressed: working ? null : updateProduct,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,

                    foregroundColor: AppColors.white,

                    elevation: AppSizes.saveButtonElevation,

                    shadowColor: Colors.black54,

                    padding: EdgeInsets.zero,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AppSizes.saveButtonRadius,
                      ),
                    ),
                  ),

                  child: const Text(
                    AppStrings.updateProduct,

                    style: TextStyle(
                      fontSize: AppSizes.saveButtonTextSize,

                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProductImageField() {
    return SizedBox(
      height: AppSizes.inputHeight,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: InkWell(
          onTap: _pickProductImage,
          borderRadius: BorderRadius.circular(AppSizes.inputRadius),
          child: InputDecorator(
            decoration: InputDecoration(
              hintText: AppStrings.uploadImage,
              hintStyle: const TextStyle(
                fontSize: AppSizes.hintTextSize,
                color: AppColors.grey,
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 10),
              prefixIconConstraints: const BoxConstraints.tightFor(
                width: 32,
                height: 30,
              ),
              suffixIconConstraints: const BoxConstraints.tightFor(
                width: 32,
                height: 30,
              ),
              prefixIcon: productImage == null
                  ? const Icon(Icons.upload_file_outlined, size: 18)
                  : FutureBuilder(
                      future: productImage!.readAsBytes(),
                      builder: (context, snapshot) => SizedBox(
                        width: 28,
                        height: 28,
                        child: snapshot.hasData
                            ? Image.memory(snapshot.data!, fit: BoxFit.cover)
                            : const Icon(Icons.image_outlined, size: 18),
                      ),
                    ),
              suffixIcon: productImage == null
                  ? null
                  : IconButton(
                      constraints: const BoxConstraints.tightFor(
                        width: 30,
                        height: 30,
                      ),
                      padding: EdgeInsets.zero,
                      tooltip: AppStrings.removeImage,
                      onPressed: () => setState(() => productImage = null),
                      icon: const Icon(Icons.close, size: 16),
                    ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.inputRadius),
                borderSide: const BorderSide(color: AppColors.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.inputRadius),
                borderSide: const BorderSide(color: AppColors.border),
              ),
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                productImage?.name ?? AppStrings.clickHere,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: AppSizes.inputTextSize),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
