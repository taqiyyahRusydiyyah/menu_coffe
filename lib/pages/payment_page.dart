import 'package:flutter/material.dart';
import '../models/coffee.dart';

class PaymentPage extends StatelessWidget {
  final List<Coffee> items;
  const PaymentPage({super.key, required this.items});

  int get total =>
      items.fold(0, (sum, item) => sum + item.price);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF6F4E37),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6F4E37),
        title: const Text("Pembayaran",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: items.map((coffee) {
                  return Card(
                    color: Colors.white,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      leading: Image.asset(coffee.image, width: 60),
                      title: Text(coffee.name,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      trailing: Text('Rp${coffee.price}',
                          style: const TextStyle(color: Colors.brown)),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Total: Rp$total",
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.brown,
                padding:
                const EdgeInsets.symmetric(horizontal: 50, vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30)),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    content: Text('Pembayaran berhasil!')));
              },
              child: const Text("Konfirmasi Pembayaran",
                  style:
                  TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
