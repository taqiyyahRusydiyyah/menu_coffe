import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const MenuCoffeApp());
}

class MenuCoffeApp extends StatelessWidget {
  const MenuCoffeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Menu Coffe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF6F4E37),
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
