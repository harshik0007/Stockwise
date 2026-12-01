import 'package:flutter/material.dart';
import '../data/repositories/user_repository.dart';
import 'account_action.dart';
import 'login_screen.dart';

class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({super.key, required this.email});
  final String email;
  @override
  State<NewPasswordScreen> createState() => _NewPasswordState();
}

class _NewPasswordState extends State<NewPasswordScreen>
    with AccountAction<NewPasswordScreen> {
  final form = GlobalKey<FormState>();
  final password = TextEditingController();
  @override
  void dispose() {
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Reset password')),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Form(
        key: form,
        child: Column(
          children: [
            TextFormField(
              controller: password,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'New password'),
              validator: (v) =>
                  (v?.length ?? 0) < 8 ? 'Use at least 8 characters.' : null,
            ),
            TextFormField(
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Confirm password'),
              validator: (v) =>
                  v != password.text ? 'Passwords must match.' : null,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: working
                  ? null
                  : () => perform(() async {
                      if (!form.currentState!.validate()) return;
                      await UserRepository.reset(widget.email, password.text);
                      if (!mounted) return;
                      message('Password reset. Please log in.');
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                        (_) => false,
                      );
                    }),
              child: const Text('Save password'),
            ),
          ],
        ),
      ),
    ),
  );
}
