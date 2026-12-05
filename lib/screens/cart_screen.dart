import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../models/product.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key, required this.cartItems, required this.onRemove});
  final ValueListenable<List<Product>> cartItems;
  final void Function(Product product) onRemove;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Sepetim')),
        body: ValueListenableBuilder<List<Product>>(
          valueListenable: cartItems,
          builder: (context, products, _) {
            if (products.isEmpty) {
              return const Center(child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [Icon(Icons.shopping_cart_outlined, size: 58, color: Colors.black26), SizedBox(height: 12), Text('Sepetin şu an boş')],
              ));
            }
            final total = products.fold<double>(0, (sum, p) => sum + p.price);
            return Column(children: [
              Expanded(child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: products.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final product = products[index];
                  return Card(elevation: 0, child: ListTile(
                    leading: CircleAvatar(backgroundColor: Color(product.color), child: const Icon(Icons.shopping_bag_outlined, color: Colors.black87)),
                    title: Text(product.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text('${product.price.toStringAsFixed(2)} ₺'),
                    trailing: IconButton(icon: const Icon(Icons.delete_outline), onPressed: () => onRemove(product)),
                  ));
                },
              )),
              SafeArea(top: false, child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                child: Column(children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    const Text('Toplam', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                    Text('${total.toStringAsFixed(2)} ₺', style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Color(0xFF3949AB))),
                  ]),
                  const SizedBox(height: 12),
                  SizedBox(width: double.infinity, child: FilledButton(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Bu eğitim projesinde ödeme simüle edilir.'))),
                    child: const Text('Alışverişi tamamla'),
                  )),
                ]),
              )),
            ]);
          },
        ),
      );
}
