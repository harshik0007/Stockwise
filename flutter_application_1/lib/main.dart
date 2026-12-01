import 'package:flutter/material.dart';
import 'data/database/native_database.dart'
    if (dart.library.js_interop) 'data/database/browser_database.dart';
import 'package:flutter_application_1/authentication/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  configureDatabase();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "StockWise",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const SplashScreen(),
    );
  }
}
