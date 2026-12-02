import '../data/repositories/user_repository.dart';
import 'account_action.dart';
import 'enter_otp.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/resources/app_colors.dart';
import 'package:flutter_application_1/resources/app_strings.dart';
import 'package:flutter_application_1/resources/app_text_size.dart';
<<<<<<< HEAD
import 'package:flutter_application_1/navigation/main_screen.dart';
=======
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
import 'package:image_picker/image_picker.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen>
    with AccountAction<RegisterScreen> {
  // -------------------------------------------------------
  // FORM KEY
  // -------------------------------------------------------

  final _formKey = GlobalKey<FormState>();

  // -------------------------------------------------------
  // Controllers
  // -------------------------------------------------------

  final fullNameController = TextEditingController();
  final profileImageNameController = TextEditingController();
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final shopController = TextEditingController();
  final phoneController = TextEditingController();
  final locationController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  XFile? profileImage;

  // -------------------------------------------------------
  // Password visibility
  // -------------------------------------------------------

  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  Future<void> selectProfileImage() async {
    final selectedImage = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (selectedImage != null && mounted) {
      setState(() {
        profileImage = selectedImage;
        profileImageNameController.text = selectedImage.name;
      });
    }
  }

  @override
  void dispose() {
    fullNameController.dispose();
    profileImageNameController.dispose();
    usernameController.dispose();
    emailController.dispose();
    shopController.dispose();
    phoneController.dispose();
    locationController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 44),

            child: Form(
              key: _formKey,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 45),

                  // ------------------- TITLE -------------------
                  const Text(
                    AppStrings.registerhere,
                    style: TextStyle(
                      fontSize: AppSizes.title,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textColor,
                    ),
                  ),

                  const SizedBox(height: 3),

                  const Text(
                    AppStrings.registerfor__,
                    style: TextStyle(
                      fontSize: AppSizes.small,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textColor,
                    ),
                  ),

                  const SizedBox(height: 30),

                  const Text(
                    AppStrings.profileImage,
                    style: TextStyle(
                      fontSize: AppSizes.small,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textColor,
                    ),
                  ),

                  const SizedBox(height: 6),

                  profileImageSelector(),

                  const SizedBox(height: 6),

                  // ---------------- FULL NAME ----------------
                  const Text(
                    AppStrings.fullName,
                    style: TextStyle(
                      fontSize: AppSizes.small,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textColor,
                    ),
                  ),

                  const SizedBox(height: 6),

                  buildTextField(
                    controller: fullNameController,
                    hintText: AppStrings.fullName,
                    icon: Icons.person_outline,
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Please enter full name'
                        : null,
                  ),

                  const SizedBox(height: 6),

                  // ---------------- SHOP NAME ----------------
                  const Text(
                    AppStrings.shopname,
                    style: TextStyle(
                      fontSize: AppSizes.small,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textColor,
                    ),
                  ),

                  const SizedBox(height: 6),

                  buildTextField(
                    controller: shopController,
                    hintText: 'XYZ Shop',
                    icon: Icons.home_outlined,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter shop name';
                      }
                      if (value.trim().length < 2) {
                        return 'Shop name must be at least 2 characters';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 6),

                  // ---------------- USERNAME ----------------
                  const Text(
                    AppStrings.only_username,
                    style: TextStyle(
                      fontSize: AppSizes.small,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textColor,
                    ),
                  ),

                  const SizedBox(height: 6),

                  buildTextField(
                    controller: usernameController,
                    hintText: 'Rohit',
                    icon: Icons.person_outline,

                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter username';
                      }

                      if (value.trim().length < 3) {
                        return 'Username must be at least 3 characters';
                      }

                      if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value.trim())) {
                        return 'Username can contain only letters';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 6),

                  // ---------------- EMAIL ----------------
                  const Text(
                    AppStrings.only_email,
                    style: TextStyle(
                      fontSize: AppSizes.small,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textColor,
                    ),
                  ),

                  const SizedBox(height: 6),

                  buildTextField(
                    controller: emailController,
                    hintText: 'abc@gmail.com',
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,

                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter email';
                      }

                      final emailRegex = RegExp(
                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                      );

                      if (!emailRegex.hasMatch(value.trim())) {
                        return 'Please enter a valid email';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 6),

                  // ---------------- PHONE ----------------
                  const Text(
                    AppStrings.phoneNo,
                    style: TextStyle(
                      fontSize: AppSizes.small,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textColor,
                    ),
                  ),

                  const SizedBox(height: 6),

                  buildTextField(
                    controller: phoneController,
                    hintText: '+91 XXXXXXXXXX',
                    icon: Icons.phone_outlined,
                    keyboardType: TextInputType.phone,

                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter phone number';
                      }

                      String phone = value.trim();

                      // Remove +91
                      if (phone.startsWith('+91')) {
                        phone = phone.substring(3);
                      }

                      // Remove spaces
                      phone = phone.replaceAll(' ', '');

                      // Check only numbers
                      if (!RegExp(r'^[0-9]+$').hasMatch(phone)) {
                        return 'Phone number can contain only numbers';
                      }

                      // Check 10 digits
                      if (phone.length != 10) {
                        return 'Phone number must be 10 digits';
                      }

                      // Indian number validation
                      if (!RegExp(r'^[6-9][0-9]{9}$').hasMatch(phone)) {
                        return 'Enter a valid phone number';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 6),

                  // ---------------- LOCATION ----------------
                  const Text(
                    AppStrings.location,
                    style: TextStyle(
                      fontSize: AppSizes.small,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textColor,
                    ),
                  ),

                  const SizedBox(height: 6),

                  buildTextField(
                    controller: locationController,
                    hintText: AppStrings.location,
                    icon: Icons.location_on_outlined,
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Please enter location'
                        : null,
                  ),

                  const SizedBox(height: 6),

                  // ---------------- PASSWORD ----------------
                  const Text(
                    AppStrings.password,
                    style: TextStyle(
                      fontSize: AppSizes.small,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textColor,
                    ),
                  ),

                  const SizedBox(height: 6),

                  buildTextField(
                    controller: passwordController,
                    hintText: '***********',
                    icon: Icons.lock_outline,

                    obscureText: !isPasswordVisible,

                    suffixIcon: IconButton(
                      icon: Icon(
                        isPasswordVisible
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: AppColors.greyColor,
                      ),

                      onPressed: () {
                        setState(() {
                          isPasswordVisible = !isPasswordVisible;
                        });
                      },
                    ),

                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter password';
                      }

                      if (value.length < 8) {
                        return 'Password must be at least 8 characters';
                      }

                      if (!RegExp(r'[A-Z]').hasMatch(value)) {
                        return 'Password needs one uppercase letter';
                      }

                      if (!RegExp(r'[a-z]').hasMatch(value)) {
                        return 'Password needs one lowercase letter';
                      }

                      if (!RegExp(r'[0-9]').hasMatch(value)) {
                        return 'Password needs one number';
                      }

                      if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
                        return 'Password needs one special character';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 6),

                  // ---------------- CONFIRM PASSWORD ----------------
                  const Text(
                    AppStrings.conpassword,
                    style: TextStyle(
                      fontSize: AppSizes.small,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textColor,
                    ),
                  ),

                  const SizedBox(height: 6),

                  buildTextField(
                    controller: confirmPasswordController,
                    hintText: '***********',
                    icon: Icons.lock_outline,

                    obscureText: !isConfirmPasswordVisible,

                    suffixIcon: IconButton(
                      icon: Icon(
                        isConfirmPasswordVisible
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: AppColors.greyColor,
                      ),

                      onPressed: () {
                        setState(() {
                          isConfirmPasswordVisible = !isConfirmPasswordVisible;
                        });
                      },
                    ),

                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please confirm password';
                      }

                      if (value != passwordController.text) {
                        return 'Passwords do not match';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 35),

                  // ---------------- REGISTER BUTTON ----------------
                  SizedBox(
                    width: double.infinity,
                    height: 56,

                    child: ElevatedButton(
                      onPressed: working ? null : registerUser,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        foregroundColor: AppColors.backgroundColor,
                        elevation: 0,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),

                      child: const Text(
                        AppStrings.onlyregister,
                        style: TextStyle(
                          fontSize: AppSizes.body,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(AppStrings.alreadyHaveAccount),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text(
                            AppStrings.login,
                            style: TextStyle(
                              color: AppColors.primaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // =======================================================
  // TEXT FORM FIELD
  // =======================================================

  Widget profileImageSelector() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: buildTextField(
        controller: profileImageNameController,
        hintText: AppStrings.uploadProfileImage,
        icon: Icons.upload_file_outlined,
        readOnly: true,
        onTap: selectProfileImage,
        validator: (_) => null,
        suffixIcon: profileImage == null
            ? null
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FutureBuilder(
                    future: profileImage!.readAsBytes(),
                    builder: (context, snapshot) => SizedBox(
                      width: 25,
                      height: 25,
                      child: snapshot.hasData
                          ? Image.memory(snapshot.data!, fit: BoxFit.cover)
                          : const Icon(Icons.image_outlined, size: 20),
                    ),
                  ),
                  IconButton(
                    constraints: const BoxConstraints.tightFor(
                      width: 32,
                      height: 32,
                    ),
                    padding: EdgeInsets.zero,
                    tooltip: AppStrings.removeImage,
                    onPressed: () => setState(() {
                      profileImage = null;
                      profileImageNameController.clear();
                    }),
                    icon: const Icon(Icons.close, size: 18),
                  ),
                ],
              ),
      ),
    );
  }

  Widget buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,

    required String? Function(String?) validator,

    bool obscureText = false,
    Widget? suffixIcon,
    bool readOnly = false,
    VoidCallback? onTap,

    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,

      obscureText: obscureText,

      readOnly: readOnly,
      onTap: onTap,

      keyboardType: keyboardType,

      validator: validator,

      style: const TextStyle(
        fontSize: AppSizes.small,
        color: AppColors.textColor,
      ),

      decoration: InputDecoration(
        hintText: hintText,

        hintStyle: TextStyle(color: AppColors.greyColor, fontSize: 14),

        prefixIcon: Icon(icon, color: AppColors.greyColor, size: 25),

        suffixIcon: suffixIcon,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 15,
        ),

        // Normal border
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),

          borderSide: const BorderSide(color: AppColors.greyColor, width: 2),
        ),

        // Focused border
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),

          borderSide: const BorderSide(color: AppColors.primaryColor, width: 2),
        ),

        // Error border
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),

          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),

        // Focused error border
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),

          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
      ),
    );
  }

  // =======================================================
  // REGISTER FUNCTION
  // =======================================================

  Future<void> registerUser() => perform(() async {
    if (!_formKey.currentState!.validate()) return;
    final email = emailController.text.trim().toLowerCase();
    final username = usernameController.text.trim();
    final password = passwordController.text;
    final details = <String, Object?>{
      'email': email,
      'username': username,
      'full_name': fullNameController.text.trim(),
      'phone': phoneController.text.trim(),
      'shop_name': shopController.text.trim(),
      'location': locationController.text.trim(),
      'profile_image': await profileImage?.readAsBytes(),
    };
    await UserRepository.available(email, username);
    if (!mounted) return;
    if (!await verifyMailbox(context, email)) return;
    await UserRepository.register(details, password);
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const MainScreen()),
      (_) => false,
    );
  });
}
