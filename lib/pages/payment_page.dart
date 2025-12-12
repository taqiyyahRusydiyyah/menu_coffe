import 'package:flutter/material.dart';
// Ganti dengan nama file model yang benar (asumsi: coffee_model.dart)
import '../models/coffee_model.dart';

class PaymentPage extends StatelessWidget {
  final List<Coffee> items;
  const PaymentPage({super.key, required this.items});

  // 1. PERBAIKI TOTAL (Tipe double, Hapus Null Coalescing karena price wajib)
  double get total =>
      items.fold(0.0, (sum, item) => sum + item.price);
  // Peringatan 'Dead Code' pada baris ini seharusnya hilang karena 'item.price'
  // sudah dideklarasikan sebagai 'double' wajib di model Coffee.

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
                      // 2. PERBAIKI NAMA PROPERTI: Ganti 'coffee.image' menjadi 'coffee.imageUrl'
                      // Karena gambarnya dari URL di data dummy, gunakan Image.network
                      leading: Image.network(coffee.imageUrl, width: 60, fit: BoxFit.cover),

                      // Nama dan Harga sudah pasti ada (required)
                      title: Text(coffee.name,
                          style: const TextStyle(fontWeight: FontWeight.bold)),

                      // Format double (harga) ke string dengan 2 angka desimal
                      trailing: Text('Rp${coffee.price.toStringAsFixed(2)}',
                          style: const TextStyle(color: Colors.brown)),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 8),
            // Format total
            Text(
              "Total: Rp${total.toStringAsFixed(2)}",
              // Peringatan 'Dead Code' pada baris ini seharusnya hilang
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
                // Di sini Anda bisa melakukan proses pembayaran/navigasi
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