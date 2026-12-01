import 'dart:convert';
import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

class AccountError implements Exception {
  const AccountError(this.message);
  final String message;
}

class EmailVerification {
  static const _url = String.fromEnvironment('STOCKWISE_OTP_URL');
  static const _key = String.fromEnvironment('STOCKWISE_OTP_PUBLIC_KEY');

  static Future<void> _post(String route, Map<String, Object> body) async {
    var url = _url.trim();
    var key = _key.trim();
    if ((url.isEmpty || key.isEmpty) &&
        !kIsWeb &&
        defaultTargetPlatform == TargetPlatform.android) {
      final config = await const MethodChannel(
        'stockwise/otp',
      ).invokeMapMethod<String, String>('readConfig');
      url = config?['url'] ?? '';
      key = config?['key'] ?? '';
    }
    final base = Uri.tryParse(url);
    if (base == null ||
        base.scheme != 'https' ||
        base.host.isEmpty ||
        key.isEmpty) {
      throw const AccountError(
        'Email verification settings are missing. Check otp.local.json and rebuild StockWise.',
      );
    }
    final http.Response response;
    try {
      response = await http
          .post(
            base.resolve('/auth/v1/$route'),
            headers: {'apikey': key, 'Content-Type': 'application/json'},
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 20));
    } on TimeoutException {
      throw const AccountError(
        'Email verification timed out. Please try again.',
      );
    } on http.ClientException {
      throw const AccountError(
        'Could not reach the email service. Check your internet connection and project URL.',
      );
    }
    if (response.statusCode < 200 || response.statusCode >= 300) {
      String? code;
      try {
        final payload = jsonDecode(response.body);
        if (payload is Map) {
          final rawCode = payload['error_code'] ?? payload['code'];
          if (rawCode is String && RegExp(r'^[a-z_]+$').hasMatch(rawCode)) {
            code = rawCode;
          }
        }
      } on FormatException {
        // Some upstream errors only provide an HTTP status.
      }
      final status = response.statusCode;
      debugPrint(
        'StockWise email $route failed (HTTP $status, ${code ?? 'no error code'}).',
      );
      throw AccountError(switch (code) {
        'email_address_not_authorized' =>
          'Supabase cannot email this address with its default sender. Configure custom SMTP in Supabase.',
        'signup_disabled' => 'New registrations are disabled in Supabase Auth.',
        'email_provider_disabled' =>
          'The email provider is disabled in Supabase Auth.',
        'email_address_invalid' => 'Enter a valid email address.',
        'otp_expired' => 'That code is invalid or expired. Request a new code.',
        'over_email_send_rate_limit' || 'over_request_rate_limit' =>
          'Too many attempts. Wait before trying again.',
        _ when status == 429 => 'Too many attempts. Wait before trying again.',
        _ when status == 401 =>
          'Supabase rejected the project key. Check the URL and publishable key in otp.local.json.',
        _ when route == 'otp' && status >= 500 =>
          'Supabase could not send the code (HTTP $status). Check the Supabase Auth logs and SMTP settings.',
        _ when route == 'verify' && status < 500 =>
          'Could not verify the code. Check it or request a new one (HTTP $status).',
        _ =>
          'Email verification request failed (HTTP $status). Check the Supabase Auth logs.',
      });
    }
  }

  static Future<void> send(String email) =>
      _post('otp', {'email': email, 'create_user': true});
  static Future<void> verify(String email, String code) =>
      _post('verify', {'email': email, 'token': code, 'type': 'email'});
}
