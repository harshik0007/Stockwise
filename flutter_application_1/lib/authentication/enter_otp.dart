import 'package:flutter/material.dart';
import 'package:flutter_application_1/resources/app_colors.dart';
import 'package:flutter_application_1/resources/app_strings.dart';
import 'package:flutter_application_1/resources/app_text_size.dart';
import '../data/email_verification.dart';
import 'account_action.dart';

Future<bool> verifyMailbox(BuildContext context, String email) async {
  if (!context.mounted) return false;
  return await Navigator.push<bool>(
        context,
        MaterialPageRoute(
          builder: (_) => EnterOtp(email: email),
        ),
      ) ??
      false;
}

class EnterOtp extends StatefulWidget {
  const EnterOtp({super.key, required this.email});
  final String email;

  @override
  State<EnterOtp> createState() => _EnterOtpState();
}

class _EnterOtpState extends State<EnterOtp> with AccountAction<EnterOtp> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController otpcontroller = TextEditingController();
  String? deliveryError;
  bool sendingCode = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _sendCode());
  }

  Future<void> _sendCode({bool showSuccess = false}) async {
    if (!mounted || sendingCode) return;
    setState(() => sendingCode = true);
    try {
      await EmailVerification.send(widget.email);
      if (!mounted) return;
      setState(() => deliveryError = null);
      if (showSuccess) message('A new code has been sent.');
    } catch (error) {
      if (!mounted) return;
      setState(() {
        deliveryError = error is AccountError
            ? error.message
            : 'Could not send the code. Please try again.';
      });
    } finally {
      if (mounted) setState(() => sendingCode = false);
    }
  }

  @override
  void dispose() {
    otpcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 10),

        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const SizedBox(height: 80),

              // Back Arrow
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },

                icon: const Icon(
                  Icons.arrow_back,
                  size: 30,
                  color: AppColors.textColor,
                ),

                padding: EdgeInsets.zero,
                alignment: Alignment.centerLeft,
              ),

              const SizedBox(height: 50),

              const Text(
                AppStrings.enterotp,
                style: TextStyle(
                  fontSize: AppSizes.title,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                deliveryError == null
                    ? sendingCode
                          ? 'Sending a code to ${widget.email}…'
                          : 'Enter the code sent to ${widget.email}.'
                    : 'Email address: ${widget.email}',
                style: TextStyle(
                  fontSize: AppSizes.small,
                  // fontWeight: FontWeight.bold
                ),
              ),
              if (deliveryError != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    deliveryError!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),

              const SizedBox(height: 50),

              const Text(
                AppStrings.otp,
                style: TextStyle(
                  fontSize: AppSizes.extraSmall,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // OTP field
              TextFormField(
                controller: otpcontroller,
                keyboardType: TextInputType.number,
                autofillHints: const [AutofillHints.oneTimeCode],

                decoration: InputDecoration(
                  hintText: 'Code from your email',

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),

                // VAlidation of otp field
                validator: (value) {
                  final code = value?.trim() ?? '';
                  if (code.isEmpty) {
                    return 'Please enter OTP';
                  }

                  if (!RegExp(r'^[0-9]+$').hasMatch(code)) {
                    return 'OTP must contain only numbers';
                  }

                  if (code.length != 6 && code.length != 8) {
                    return 'OTP must be 6 or 8 digits';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                height: 48,

                child: ElevatedButton(
                  onPressed: (working || sendingCode)
                      ? null
                      : () => perform(() async {
                          if (!_formKey.currentState!.validate()) return;
                          await EmailVerification.verify(
                            widget.email,
                            otpcontroller.text.trim(),
                          );
                          if (context.mounted) Navigator.pop(context, true);
                        }),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    foregroundColor: AppColors.backgroundColor,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),

                  child: const Text(
                    AppStrings.verify,
                    style: TextStyle(
                      fontSize: AppSizes.body,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // Back to login
              Align(
                alignment: Alignment.center,

                child: TextButton(
                  onPressed: (working || sendingCode)
                      ? null
                      : () => perform(() => _sendCode(showSuccess: true)),
                  child: Text(
                    sendingCode
                        ? 'Sending code…'
                        : deliveryError == null
                        ? 'Resend code'
                        : 'Retry sending code',
                    style: TextStyle(
                      color: AppColors.primaryColor,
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
}
