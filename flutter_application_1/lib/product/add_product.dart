<<<<<<< HEAD
import '../widgets/inventory_view.dart';
import '../authentication/account_action.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/resources/app_colors.dart';
import 'package:flutter_application_1/resources/app_strings.dart';
import 'package:flutter_application_1/resources/app_text_size.dart';
=======
import 'package:flutter/material.dart';

import 'package:flutter_application_1/resources/app_colors.dart';
import 'package:flutter_application_1/resources/app_strings.dart';
import 'package:flutter_application_1/resources/app_text_size.dart';

>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
import 'package:image_picker/image_picker.dart';

class AddProductPage extends StatefulWidget {
  const AddProductPage({super.key});

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

<<<<<<< HEAD
class _AddProductPageState extends State<AddProductPage>
    with AccountAction<AddProductPage> {
=======
class _AddProductPageState extends State<AddProductPage> {
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
  final _formKey = GlobalKey<FormState>();

  final TextEditingController productNameController = TextEditingController();

  final TextEditingController categoryController = TextEditingController();

  final TextEditingController purchasePriceController = TextEditingController();

  final TextEditingController sellingPriceController = TextEditingController();

  final TextEditingController initialStockController = TextEditingController();

  final TextEditingController minimumStockController = TextEditingController();

  final TextEditingController descriptionController = TextEditingController();

<<<<<<< HEAD
  final TextEditingController productCodeController = TextEditingController(
    text: 'Assigned on save',
  );

  XFile? productImage;

  Future<void> _pickProductImage() async {
    final selectedImage = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (selectedImage != null && mounted) {
      setState(() => productImage = selectedImage);
=======
  XFile? productImage;

  Future<void> _pickProductImage() async {
    try {
      final selectedImage = await ImagePicker().pickImage(
        source: ImageSource.gallery,
      );

      if (selectedImage != null && mounted) {
        setState(() {
          productImage = selectedImage;
        });
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Unable to select image'),
          backgroundColor: AppColors.errorColor,
        ),
      );
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
    }
  }

  @override
  void dispose() {
    productNameController.dispose();
    categoryController.dispose();
    purchasePriceController.dispose();
    sellingPriceController.dispose();
    initialStockController.dispose();
    minimumStockController.dispose();
    descriptionController.dispose();
<<<<<<< HEAD
    productCodeController.dispose();
=======
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238

    super.dispose();
  }

  // =================================================
  // BACK TO PRODUCT SCREEN
  // =================================================

  void goToProductScreen() {
    Navigator.pop(context);
  }

  // =================================================
  // SAVE PRODUCT
  // =================================================

<<<<<<< HEAD
  Future<void> saveProduct() => perform(() async {
    if (!_formKey.currentState!.validate()) return;
    await InventoryRepository.saveProduct(
      opening: initialStockController.text,
      name: productNameController.text,
      category: categoryController.text,
      description: descriptionController.text,
      purchase: purchasePriceController.text,
      price: sellingPriceController.text,
      minimum: minimumStockController.text,
      image: await productImage?.readAsBytes(),
    );
    if (!mounted) return;
    message(AppStrings.productSaved);
    Navigator.pop(context);
  });
=======
  void saveProduct() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(AppStrings.productSaved),
          backgroundColor: AppColors.green,
        ),
      );
    }
  }

  String? _requiredValidation(String? value, String message) {
    if (value == null || value.trim().isEmpty) {
      return message;
    }
    return null;
  }

  String? _priceValidation(String? value, String requiredMessage) {
    if (value == null || value.trim().isEmpty) {
      return requiredMessage;
    }

    final price = double.tryParse(value.replaceAll('₹', '').trim());
    if (price == null || !price.isFinite) {
      return AppStrings.validPriceRequired;
    }
    if (price < 0) {
      return AppStrings.negativePriceNotAllowed;
    }
    return null;
  }

  String? _sellingPriceValidation(String? value) {
    final priceError = _priceValidation(value, AppStrings.sellingPriceRequired);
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

  String? _stockValidation(String? value, String requiredMessage) {
    if (value == null || value.trim().isEmpty) {
      return requiredMessage;
    }

    final stock = int.tryParse(value.trim());
    if (stock == null) {
      return AppStrings.validWholeNumberRequired;
    }
    if (stock < 0) {
      return AppStrings.negativeStockNotAllowed;
    }
    return null;
  }

  // =================================================
  // NORMAL TEXT FIELD
  // =================================================
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238

  Widget productField({
    required String label,
    required String hint,
    required TextEditingController controller,
<<<<<<< HEAD
    bool number = false,
    bool readOnly = false,
=======
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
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
            fontWeight: FontWeight.bold,
            color: AppColors.black,
          ),
        ),

        const SizedBox(height: AppSizes.labelSpacing),

        TextFormField(
          controller: controller,
          keyboardType: keyboardType,

          style: const TextStyle(
            fontSize: AppSizes.small,
            color: AppColors.textColor,
          ),

          validator: validator,

          decoration: InputDecoration(
            hintText: hint,

            hintStyle: const TextStyle(
              fontSize: AppSizes.small,
              color: AppColors.grey,
            ),

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 5,
            ),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.inputRadius),
              borderSide: const BorderSide(color: AppColors.border, width: 1.2),
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.inputRadius),
              borderSide: const BorderSide(color: AppColors.border, width: 1.2),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.inputRadius),
              borderSide: const BorderSide(
                color: AppColors.primaryColor,
                width: 1.2,
              ),
            ),

            errorStyle: const TextStyle(
              fontSize: AppSizes.extraSmall,
              color: AppColors.errorColor,
            ),

            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.inputRadius),
              borderSide: const BorderSide(
                color: AppColors.errorColor,
                width: 1.2,
              ),
            ),

            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.inputRadius),
              borderSide: const BorderSide(
                color: AppColors.errorColor,
                width: 1.2,
              ),
            ),
          ),
        ),

        const SizedBox(height: AppSizes.fieldSpacing),
      ],
    );
  }

  // =================================================
  // DESCRIPTION FIELD
  // =================================================

  Widget _buildDescriptionField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          AppStrings.description,
          style: TextStyle(
            fontSize: AppSizes.extraSmall,
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
            fontWeight: FontWeight.bold,
            color: AppColors.black,
          ),
        ),

        const SizedBox(height: AppSizes.labelSpacing),

        SizedBox(
<<<<<<< HEAD
          height: AppSizes.inputHeight,
          child: TextFormField(
            controller: controller,
            readOnly: readOnly,

            keyboardType: number ? TextInputType.number : TextInputType.text,

            style: const TextStyle(fontSize: AppSizes.inputTextSize),

            validator: readOnly
                ? null
                : (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Required';
                    }

                    return null;
                  },

            decoration: InputDecoration(
              hintText: hint,

              hintStyle: const TextStyle(
                fontSize: AppSizes.hintTextSize,
                color: AppColors.grey,
              ),

              contentPadding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 5,
              ),
=======
          height: 50,
          child: TextFormField(
            controller: descriptionController,
            maxLines: 2,

            style: const TextStyle(
              fontSize: AppSizes.small,
              color: AppColors.textColor,
            ),

            decoration: InputDecoration(
              hintText: AppStrings.enterDescription,

              hintStyle: const TextStyle(
                fontSize: AppSizes.small,
                color: AppColors.grey,
              ),

              contentPadding: const EdgeInsets.all(10),
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.inputRadius),
                borderSide: const BorderSide(
                  color: AppColors.border,
                  width: 1.2,
                ),
              ),

              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.inputRadius),
                borderSide: const BorderSide(
                  color: AppColors.border,
                  width: 1.2,
                ),
              ),

              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.inputRadius),
                borderSide: const BorderSide(
<<<<<<< HEAD
                  color: AppColors.primary,
                  width: 1.2,
                ),
              ),

              errorStyle: const TextStyle(fontSize: 7),
=======
                  color: AppColors.primaryColor,
                  width: 1.2,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.inputRadius),
                borderSide: const BorderSide(
                  color: AppColors.errorColor,
                  width: 1.2,
                ),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.inputRadius),
                borderSide: const BorderSide(
                  color: AppColors.errorColor,
                  width: 1.2,
                ),
              ),
              errorStyle: const TextStyle(
                fontSize: AppSizes.extraSmall,
                color: AppColors.errorColor,
              ),
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
            ),
          ),
        ),

        const SizedBox(height: AppSizes.fieldSpacing),
      ],
    );
  }

<<<<<<< HEAD
=======
  // =================================================
  // PRODUCT IMAGE FIELD
  // =================================================

  Widget _buildProductImageField() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: InkWell(
        onTap: _pickProductImage,
        borderRadius: BorderRadius.circular(AppSizes.inputRadius),

        child: InputDecorator(
          decoration: InputDecoration(
            hintText: AppStrings.uploadImage,

            hintStyle: const TextStyle(
              fontSize: AppSizes.small,
              color: AppColors.grey,
            ),

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 5,
            ),

            prefixIconConstraints: const BoxConstraints.tightFor(
              width: 32,
              height: 30,
            ),

            suffixIconConstraints: const BoxConstraints.tightFor(
              width: 32,
              height: 30,
            ),

            prefixIcon: productImage == null
                ? const Icon(
                    Icons.upload_file_outlined,
                    size: 18,
                    color: AppColors.grey,
                  )
                : FutureBuilder(
                    future: productImage!.readAsBytes(),
                    builder: (context, snapshot) {
                      return SizedBox(
                        width: 28,
                        height: 28,
                        child: snapshot.hasData
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: Image.memory(
                                  snapshot.data!,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : const Icon(
                                Icons.image_outlined,
                                size: 18,
                                color: AppColors.grey,
                              ),
                      );
                    },
                  ),

            suffixIcon: productImage == null
                ? null
                : MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: IconButton(
                      constraints: const BoxConstraints.tightFor(
                        width: 30,
                        height: 30,
                      ),
                      padding: EdgeInsets.zero,
                      tooltip: AppStrings.removeImage,

                      onPressed: () {
                        setState(() {
                          productImage = null;
                        });
                      },

                      icon: const Icon(
                        Icons.close,
                        size: 16,
                        color: AppColors.grey,
                      ),
                    ),
                  ),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.inputRadius),
              borderSide: const BorderSide(color: AppColors.border, width: 1.2),
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.inputRadius),
              borderSide: const BorderSide(color: AppColors.border, width: 1.2),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.inputRadius),
              borderSide: const BorderSide(
                color: AppColors.primaryColor,
                width: 1.2,
              ),
            ),
          ),

          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              productImage?.name ?? AppStrings.clickHere,
              overflow: TextOverflow.ellipsis,

              style: const TextStyle(
                fontSize: AppSizes.small,
                color: AppColors.textColor,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // =================================================
  // BUILD
  // =================================================

>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,

      // =================================================
      // APP BAR
      // =================================================
      appBar: AppBar(
<<<<<<< HEAD
        backgroundColor: AppColors.primary,
        elevation: 0,

        toolbarHeight: AppSizes.appBarHeight,

=======
        backgroundColor: AppColors.primaryColor,
        elevation: 0,
        toolbarHeight: AppSizes.appBarHeight,
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
        automaticallyImplyLeading: false,

        title: Row(
          children: [
<<<<<<< HEAD
            // BACK BUTTON
            IconButton(
              onPressed: goToProductScreen,

              padding: EdgeInsets.zero,

              icon: const Icon(
                Icons.arrow_back,
                color: AppColors.white,
                size: AppSizes.backIconSize,
=======
            MouseRegion(
              cursor: SystemMouseCursors.click,

              child: IconButton(
                onPressed: goToProductScreen,
                padding: EdgeInsets.zero,

                icon: const Icon(
                  Icons.arrow_back,
                  color: AppColors.white,
                  size: AppSizes.backIconSize,
                ),
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
              ),
            ),

            const SizedBox(width: AppSizes.titleSpacing),

            const Text(
              AppStrings.addProduct,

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
<<<<<<< HEAD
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
                hint: '',
                controller: productCodeController,
                readOnly: true,
              ),

              // Product Name
=======
              // PRODUCT IMAGE
              const Text(
                AppStrings.productImage,

                style: TextStyle(
                  fontSize: AppSizes.extraSmall,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
              ),

              const SizedBox(height: AppSizes.labelSpacing),

              _buildProductImageField(),

              const SizedBox(height: AppSizes.fieldSpacing),

              // PRODUCT NAME
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
              productField(
                label: AppStrings.productName,
                hint: AppStrings.enterProductName,
                controller: productNameController,
<<<<<<< HEAD
              ),

              // Category
=======
                validator: (value) => _requiredValidation(
                  value,
                  AppStrings.productNameRequired,
                ),
              ),

              // CATEGORY
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
              productField(
                label: AppStrings.category,
                hint: AppStrings.enterCategory,
                controller: categoryController,
<<<<<<< HEAD
              ),

              const Text(
                AppStrings.description,
                style: TextStyle(
                  fontSize: AppSizes.labelSize,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppSizes.labelSpacing),
              SizedBox(
                height: 50,
                child: TextFormField(
                  controller: descriptionController,
                  maxLines: 2,
                  style: const TextStyle(fontSize: AppSizes.inputTextSize),
                  decoration: InputDecoration(
                    hintText: AppStrings.enterDescription,
                    hintStyle: const TextStyle(
                      fontSize: AppSizes.hintTextSize,
                      color: AppColors.grey,
                    ),
                    contentPadding: const EdgeInsets.all(10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppSizes.inputRadius),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppSizes.inputRadius),
                      borderSide: const BorderSide(color: AppColors.border),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSizes.fieldSpacing),

              // Purchase Price
=======
                validator: (value) => _requiredValidation(
                  value,
                  AppStrings.categoryRequired,
                ),
              ),

              // DESCRIPTION
              _buildDescriptionField(),

              // PURCHASE PRICE
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
              productField(
                label: AppStrings.purchasePrice,
                hint: AppStrings.enterPurchasePrice,
                controller: purchasePriceController,
<<<<<<< HEAD
                number: true,
              ),

              // Selling Price
=======
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (value) =>
                    _priceValidation(value, AppStrings.purchasePriceRequired),
              ),

              // SELLING PRICE
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
              productField(
                label: AppStrings.sellingPrice,
                hint: AppStrings.enterSellingPrice,
                controller: sellingPriceController,
<<<<<<< HEAD
                number: true,
              ),

              // Minimum Stock
=======
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: _sellingPriceValidation,
              ),

              // MINIMUM STOCK
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
              productField(
                label: AppStrings.minimumStock,
                hint: AppStrings.enterMinimumStock,
                controller: minimumStockController,
<<<<<<< HEAD
                number: true,
              ),

              // Initial Stock
=======
                keyboardType: TextInputType.number,
                validator: (value) =>
                    _stockValidation(value, AppStrings.minimumStockRequired),
              ),

              // INITIAL STOCK
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
              productField(
                label: AppStrings.initialStock,
                hint: AppStrings.enterInitialStock,
                controller: initialStockController,
<<<<<<< HEAD
                number: true,
=======
                keyboardType: TextInputType.number,
                validator: (value) =>
                    _stockValidation(value, AppStrings.initialStockRequired),
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
              ),

              const SizedBox(height: 5),

              // =================================================
<<<<<<< HEAD
              // SAVE PRODUCT BUTTON
              // =================================================
              Center(
                child: SizedBox(
                  width: double.infinity,
                  height: AppSizes.saveButtonHeight,

                  child: ElevatedButton(
                    onPressed: working ? null : saveProduct,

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
                      AppStrings.saveProduct,

                      style: TextStyle(
                        fontSize: AppSizes.saveButtonTextSize,
                        fontWeight: FontWeight.bold,
                      ),
=======
              // ADD PRODUCT BUTTON
              // =================================================
              SizedBox(
                width: double.infinity,
                height: AppSizes.saveButtonHeight,

                child: ElevatedButton(
                  onPressed: saveProduct,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,

                    foregroundColor: AppColors.white,

                    elevation: AppSizes.saveButtonElevation,

                    shadowColor: AppColors.blackShadow,

                    padding: EdgeInsets.zero,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AppSizes.saveButtonRadius,
                      ),
                    ),
                  ),

                  child: const Text(
                    AppStrings.addProduct,

                    style: TextStyle(
                      fontSize: AppSizes.saveButtonTextSize,
                      fontWeight: FontWeight.bold,
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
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
<<<<<<< HEAD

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
=======
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
}
