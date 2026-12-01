package com.example.flutter_application_1

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "stockwise/otp")
            .setMethodCallHandler { call, result ->
                if (call.method == "readConfig") {
                    result.success(mapOf(
                        "url" to getString(R.string.stockwise_otp_url),
                        "key" to getString(R.string.stockwise_otp_public_key),
                    ))
                } else {
                    result.notImplemented()
                }
            }
    }
}
