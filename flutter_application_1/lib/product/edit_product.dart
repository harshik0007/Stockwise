<<<<<<< HEAD
import '../widgets/inventory_view.dart';
import '../authentication/account_action.dart';
=======
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
import 'package:flutter/material.dart';
import 'package:flutter_application_1/resources/app_colors.dart';
import 'package:flutter_application_1/resources/app_strings.dart';
import 'package:flutter_application_1/resources/app_text_size.dart';
<<<<<<< HEAD

import 'package:image_picker/image_picker.dart';

class EditProductPage extends StatefulWidget {
  const EditProductPage({super.key, required this.product});
  final Product product;
=======
import 'package:image_picker/image_picker.dart';

class EditProductPage extends StatefulWidget {
  const EditProductPage({super.key});
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238

  @override
  State<EditProductPage> createState() => _EditProductPageState();
}

<<<<<<< HEAD
class _EditProductPageState extends State<EditProductPage>
    with AccountAction<EditProductPage> {
=======
class _EditProductPageState extends State<EditProductPage> {
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
  // =================================================
  // FORM KEY
  // =================================================

  final _formKey = GlobalKey<FormState>();

  // =================================================
  // CONTROLLERS
  // =================================================

<<<<<<< HEAD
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
=======
  final TextEditingController productNameController = TextEditingController(
    text: 'Bangles',
  );

  final TextEditingController productCodeController = TextEditingController(
    text: 'PRD-0001',
  );

  final TextEditingController categoryController = TextEditingController(
    text: 'Bangles',
  );

  final TextEditingController purchasePriceController = TextEditingController(
    text: '80',
  );

  final TextEditingController sellingPriceController = TextEditingController(
    text: '149',
  );

  final TextEditingController minimumStockController = TextEditingController(
    text: '100',
  );

  final TextEditingController descriptionController = TextEditingController(
    text: 'Golden banges',
  );

  XFile? productImage;
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238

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

<<<<<<< HEAD
  String? requiredValidation(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
=======
  String? requiredValidation(String? value, String requiredMessage) {
    if (value == null || value.trim().isEmpty) {
      return requiredMessage;
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
    }

    return null;
  }

  // =================================================
  // PRICE VALIDATION
  // =================================================

<<<<<<< HEAD
  String? priceValidation(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
=======
  String? priceValidation(String? value, String requiredMessage) {
    if (value == null || value.trim().isEmpty) {
      return requiredMessage;
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
    }

    final price = double.tryParse(value.replaceAll('₹', '').trim());

<<<<<<< HEAD
    if (price == null) {
      return 'Enter a valid price';
    }

    if (price < 0) {
      return 'Price cannot be negative';
=======
    if (price == null || !price.isFinite) {
      return AppStrings.validPriceRequired;
    }

    if (price < 0) {
      return AppStrings.negativePriceNotAllowed;
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
    }

    return null;
  }

  // =================================================
  // STOCK VALIDATION
  // =================================================

<<<<<<< HEAD
  String? stockValidation(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
=======
  String? stockValidation(String? value, String requiredMessage) {
    if (value == null || value.trim().isEmpty) {
      return requiredMessage;
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
    }

    final stock = int.tryParse(value.trim());

    if (stock == null) {
<<<<<<< HEAD
      return 'Enter a valid whole number';
    }

    if (stock < 0) {
      return 'Stock cannot be negative';
=======
      return AppStrings.validWholeNumberRequired;
    }

    if (stock < 0) {
      return AppStrings.negativeStockNotAllowed;
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
    }

    return null;
  }

<<<<<<< HEAD
=======
  String? sellingPriceValidation(String? value) {
    final priceError = priceValidation(
      value,
      AppStrings.sellingPriceRequired,
    );
    if (priceError != null) {
      return priceError;
    }

    final purchasePrice = double.tryParse(
      purchasePriceController.text.replaceAll('₹', '').trim(),
    );
    final sellingPrice = double.parse(value!.replaceAll('₹', '').trim());
    if (purchasePrice != null && sellingPrice < purchasePrice) {
      return AppStrings.sellingPriceBelowPurchasePrice;
    }
    return null;
  }

>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
  // =================================================
  // UPDATE PRODUCT
  // =================================================

<<<<<<< HEAD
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
=======
  void updateProduct() {
    // First check all fields
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // ================= SUCCESS =================

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(AppStrings.updatedSuccessfully),
        backgroundColor: AppColors.green,
      ),
    );

    // Database update code will come here later.
  }

  // =================================================
  // TEXT FIELD
  // =================================================
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238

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
<<<<<<< HEAD
            fontSize: AppSizes.labelSize,
=======
            fontSize: AppSizes.extraSmall,
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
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
<<<<<<< HEAD
            fontSize: AppSizes.inputTextSize,
=======
            fontSize: AppSizes.small,
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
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
<<<<<<< HEAD
              borderSide: const BorderSide(color: Colors.red),
=======
              borderSide: const BorderSide(color: AppColors.errorColor),
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
            ),

            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.inputRadius),
<<<<<<< HEAD
              borderSide: const BorderSide(color: Colors.red),
            ),

            errorStyle: const TextStyle(fontSize: 8, color: Colors.red),
=======
              borderSide: const BorderSide(color: AppColors.errorColor),
            ),

            errorStyle: const TextStyle(
              fontSize: AppSizes.extraSmall,
              color: AppColors.errorColor,
            ),
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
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
<<<<<<< HEAD
                  fontSize: AppSizes.labelSize,
=======
                  fontSize: AppSizes.extraSmall,
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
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
<<<<<<< HEAD
                  return requiredValidation(value, 'Product name');
=======
                  return requiredValidation(
                    value,
                    AppStrings.productNameRequired,
                  );
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
                },
              ),

              // CATEGORY
              productField(
                label: AppStrings.category,
                controller: categoryController,

                validator: (value) {
<<<<<<< HEAD
                  return requiredValidation(value, 'Category');
=======
                  return requiredValidation(value, AppStrings.categoryRequired);
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
                },
              ),

              // DESCRIPTION
              productField(
                label: AppStrings.description,
                controller: descriptionController,
<<<<<<< HEAD
                validator: (_) => null,
=======
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
              ),

              // PURCHASE PRICE
              productField(
                label: AppStrings.purchasePrice,
                controller: purchasePriceController,

                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),

                validator: (value) {
<<<<<<< HEAD
                  return priceValidation(value, 'Purchase price');
=======
                  return priceValidation(
                    value,
                    AppStrings.purchasePriceRequired,
                  );
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
                },
              ),

              // SELLING PRICE
              productField(
                label: AppStrings.sellingPrice,
                controller: sellingPriceController,

                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),

<<<<<<< HEAD
                validator: (value) {
                  return priceValidation(value, 'Selling price');
                },
=======
                validator: sellingPriceValidation,
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
              ),

              // MINIMUM STOCK
              productField(
                label: AppStrings.minimumStock,
                controller: minimumStockController,

                keyboardType: TextInputType.number,

                validator: (value) {
<<<<<<< HEAD
                  return stockValidation(value, 'Minimum stock');
=======
                  return stockValidation(
                    value,
                    AppStrings.minimumStockRequired,
                  );
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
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
<<<<<<< HEAD
                  onPressed: working ? null : updateProduct,
=======
                  onPressed: updateProduct,
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238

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
<<<<<<< HEAD
                fontSize: AppSizes.hintTextSize,
=======
                fontSize: AppSizes.small,
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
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
<<<<<<< HEAD
                style: const TextStyle(fontSize: AppSizes.inputTextSize),
=======
                style: const TextStyle(fontSize: AppSizes.small),
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
              ),
            ),
          ),
        ),
      ),
    );
  }
}
