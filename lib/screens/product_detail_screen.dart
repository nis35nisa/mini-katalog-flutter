import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key, required this.product, required this.onAdd});
  final Product product;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Ürün detayı')),
        body: ListView(padding: const EdgeInsets.all(20), children: [
          Container(
            height: 280,
            decoration: BoxDecoration(color: Color(product.color), borderRadius: BorderRadius.circular(28)),
            child: Icon(_iconFor(product.icon), size: 112, color: const Color(0xFF263238)),
          ),
          const SizedBox(height: 22),
          Text(product.category.toUpperCase(), style: const TextStyle(color: Colors.black54, letterSpacing: 1.2)),
          const SizedBox(height: 6),
          Text(product.title, style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          Text('${product.price.toStringAsFixed(2)} ₺', style: const TextStyle(fontSize: 22, color: Color(0xFF3949AB), fontWeight: FontWeight.bold)),
          const SizedBox(height: 22),
          const Text('Ürün hakkında', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(product.description, style: const TextStyle(fontSize: 16, height: 1.5, color: Colors.black87)),
          const SizedBox(height: 28),
          FilledButton.icon(
            onPressed: () {
              onAdd();
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ürün sepete eklendi.')));
            },
            icon: const Icon(Icons.add_shopping_cart), label: const Text('Sepete ekle'),
            style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
          ),
        ]),
      );

  IconData _iconFor(String name) => switch (name) {
    'headphones' => Icons.headphones,
    'watch' => Icons.watch,
    'coffee' => Icons.coffee,
    'backpack' => Icons.backpack,
    'speaker' => Icons.speaker,
    'lamp' => Icons.light,
    _ => Icons.shopping_bag,
  };
}
