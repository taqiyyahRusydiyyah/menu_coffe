import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/coffee.dart';
import '../widgets/coffee_grid_card.dart';
import 'detail_page.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  List<Coffee> coffeeList = [];

  @override
  void initState() {
    super.initState();
    loadCoffeeData();
  }

  Future<void> loadCoffeeData() async {
    final jsonStr = await rootBundle.loadString('assets/data/coffee_menu.json');
    final data = json.decode(jsonStr) as List<dynamic>;
    setState(() {
      coffeeList = data.map((item) => Coffee.fromJson(item)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF6F4E37),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6F4E37),
        elevation: 0,
        title: const Text(
          "Menu Kopi",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: coffeeList.isEmpty
              ? const Center(
            child: CircularProgressIndicator(
              color: Colors.brown,
            ),
          )
              : GridView.builder(
            itemCount: coffeeList.length,
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.05,
              crossAxisSpacing: 6,
              mainAxisSpacing: 6,
            ),
            itemBuilder: (context, index) {
              final c = coffeeList[index];
              return CoffeeGridCard(
                coffee: c,
                onTap: () {
                  Navigator.push(
                    context,
                    PageRouteBuilder(
                      transitionDuration:
                      const Duration(milliseconds: 400),
                      pageBuilder: (_, __, ___) => DetailPage(coffee: c),
                      transitionsBuilder: (_, anim, __, child) =>
                          FadeTransition(opacity: anim, child: child),
                    ),
                  );
                },
                onAdd: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content:
                      Text('${c.name} ditambahkan ke keranjang ☕'),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
