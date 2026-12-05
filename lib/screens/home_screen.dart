import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/catalog_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _service = CatalogService();
  final _search = TextEditingController();
  late Future<List<Product>> _products;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _products = _service.loadProducts();
    _search.addListener(() => setState(() => _query = _search.text));
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xFFF6F7FB),
        appBar: AppBar(
          title: const Text('Mini Katalog', style: TextStyle(fontWeight: FontWeight.w800)),
          actions: [
            IconButton(
              tooltip: 'Sepetim',
              onPressed: () => Navigator.pushNamed(context, '/cart'),
              icon: const Icon(Icons.shopping_bag_outlined),
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: FutureBuilder<List<Product>>(
          future: _products,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text('Ürünler yüklenemedi: ${snapshot.error}'));
            }
            final all = snapshot.data ?? [];
            final products = all.where((p) =>
                p.title.toLowerCase().contains(_query.toLowerCase()) ||
                p.category.toLowerCase().contains(_query.toLowerCase())).toList();
            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Color(0xFF3949AB), Color(0xFF7986CB)]),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('Kendine güzel bir şey seç', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                        SizedBox(height: 6),
                        Text('Günlük yaşamına eşlik edecek ürünler.', style: TextStyle(color: Colors.white70)),
                      ]),
                    ),
                    const SizedBox(height: 18),
                    TextField(
                      controller: _search,
                      decoration: InputDecoration(
                        hintText: 'Ürün veya kategori ara', prefixIcon: const Icon(Icons.search),
                        filled: true, fillColor: Colors.white,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text('Öne çıkan ürünler', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
                  ]),
                )),
                if (products.isEmpty)
                  const SliverFillRemaining(child: Center(child: Text('Aramana uygun ürün bulunamadı.')))
                else
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                    sliver: SliverGrid.builder(
                      itemCount: products.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2, mainAxisSpacing: 14, crossAxisSpacing: 14, childAspectRatio: .70,
                      ),
                      itemBuilder: (context, index) => _ProductCard(product: products[index]),
                    ),
                  ),
              ],
            );
          },
        ),
      );
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) => InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => Navigator.pushNamed(context, '/detail', arguments: product),
        child: Card(
          margin: EdgeInsets.zero,
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          clipBehavior: Clip.antiAlias,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(child: Container(
              width: double.infinity,
              color: Color(product.color),
              child: Icon(_productIcon(product.icon), size: 74, color: const Color(0xFF263238)),
            )),
            Padding(padding: const EdgeInsets.fromLTRB(12, 11, 12, 13), child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.category, style: const TextStyle(fontSize: 11, color: Colors.black54)),
                const SizedBox(height: 4),
                Text(product.title, maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                const SizedBox(height: 7),
                Text('${product.price.toStringAsFixed(2)} ₺',
                    style: const TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF3949AB))),
              ],
            )),
          ]),
        ),
      );
}

IconData _productIcon(String name) => switch (name) {
  'headphones' => Icons.headphones,
  'watch' => Icons.watch,
  'coffee' => Icons.coffee,
  'backpack' => Icons.backpack,
  'speaker' => Icons.speaker,
  'lamp' => Icons.light,
  _ => Icons.shopping_bag,
};
