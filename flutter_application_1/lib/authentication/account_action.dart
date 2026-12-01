import 'package:flutter/material.dart';
import '../data/email_verification.dart';

mixin AccountAction<T extends StatefulWidget> on State<T> {
  bool working = false;
  Future<void> perform(Future<void> Function() action) async {
    if (working) return;
    setState(() => working = true);
    try {
      await action();
    } catch (error) {
      if (mounted)
        message(
          error is AccountError
              ? error.message
              : 'Could not complete this action. Please try again.',
        );
    } finally {
      if (mounted) setState(() => working = false);
    }
  }

  void message(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }
}
