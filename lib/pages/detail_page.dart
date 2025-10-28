import 'package:flutter/material.dart';
import '../models/coffee.dart';
import 'payment_page.dart';

class DetailPage extends StatelessWidget {
  final Coffee coffee;
  const DetailPage({super.key, required this.coffee});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF6F4E37),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6F4E37),
        title: Text(coffee.name,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          Hero(
            tag: 'coffee-image-${coffee.id}',
            child: Image.asset(coffee.image,
                height: 220, width: double.infinity, fit: BoxFit.cover),
          ),
          const SizedBox(height: 16),
          Text(coffee.name,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('Rp${coffee.price}',
              style: const TextStyle(color: Colors.white70, fontSize: 20)),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              coffee.description,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.brown,
                padding:
                const EdgeInsets.symmetric(horizontal: 50, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PaymentPage(items: [coffee]),
                  ),
                );
              },
              child: const Text("Bayar Sekarang",
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}
