import 'package:flutter/material.dart';
import 'scanner_screen.dart';

void main() {
  runApp(const TrakindoApp());
}

class TrakindoApp extends StatelessWidget {
  const TrakindoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Trakindo HSE Scanner',
      theme: ThemeData(
        primarySwatch: Colors.amber,
      ),
      home: const ScannerScreen(),
    );
  }
}
