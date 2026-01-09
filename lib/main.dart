import 'package:flutter/material.dart';
import 'screens/create_advisory_screen.dart';

void main() {
  runApp(const BullsAssetsApp());
}

class BullsAssetsApp extends StatelessWidget {
  const BullsAssetsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BullsAssets',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F7FB),
      ),
      home: const CreateAdvisoryScreen(),
    );
  }
}
