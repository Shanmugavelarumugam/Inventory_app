import 'package:flutter/material.dart';
import 'package:inventory_management/presentation/screens/dashboard_screen.dart';
import 'package:inventory_management/presentation/screens/login_screen.dart';
import 'package:inventory_management/presentation/widgets/bottom_nav_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ERP App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const MainApp(), // <--- Dashboard with Bottom Nav Bar
    );
  }
}
