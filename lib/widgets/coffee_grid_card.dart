import 'package:flutter/material.dart';
// 1. PERBAIKI IMPORT: Ganti '../models/coffee.dart.backup' dengan nama file model yang benar
import '../models/coffee_model.dart';

class CoffeeGridCard extends StatefulWidget {
  final Coffee coffee;
  final VoidCallback onTap;
  final VoidCallback onAdd;

  const CoffeeGridCard({
    super.key,
    required this.coffee,
    required this.onTap,
    required this.onAdd,
  });

  @override
  State<CoffeeGridCard> createState() => _CoffeeGridCardState();
}

class _CoffeeGridCardState extends State<CoffeeGridCard>
    with SingleTickerProviderStateMixin {
  double _scale = 1.0;
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      lowerBound: 0.95,
      upperBound: 1.0,
    )..addListener(() {
      setState(() => _scale = _controller.value);
    });
    _controller.value = 1.0;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleAdd() async {
    _controller.reverse();
    await Future.delayed(const Duration(milliseconds: 100));
    _controller.forward();
    widget.onAdd();
  }

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: _scale,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                // PERINGATAN DEPRECATED: Sebaiknya ganti withOpacity dengan withAlpha atau fromRGBO jika ada waktu.
                color: Colors.brown.withOpacity(0.15),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          margin: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius:
                const BorderRadius.vertical(top: Radius.circular(10)),
                // 2. PERBAIKI TAMPILAN GAMBAR:
                //    - Ganti Image.asset menjadi Image.network
                //    - Ganti widget.coffee.image menjadi widget.coffee.imageUrl
                child: Image.network(
                  widget.coffee.imageUrl,
                  height: 100,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  // Tambahkan loading builder untuk feedback visual
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      height: 100,
                      color: Colors.grey[200],
                      child: Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                              loadingProgress.expectedTotalBytes!
                              : null,
                        ),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 6.0, vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        widget.coffee.name,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Colors.brown,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    // 3. PERBAIKI FORMAT HARGA: Format double ke string
                    Text(
                      'Rp${widget.coffee.price.toStringAsFixed(0)}', // Gunakan 0 jika tidak ingin desimal
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding:
                const EdgeInsets.only(right: 6, bottom: 6, top: 0),
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: _handleAdd,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6F4E37),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.add_shopping_cart,
                              color: Colors.white, size: 13),
                          SizedBox(width: 3),
                          Text(
                            // 4. PERBAIKI TYPO 'Keranjang' (jika Anda ingin)
                            'Keranjang',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}