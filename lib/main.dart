import 'package:flutter/material.dart';
import 'models/product.dart';
import 'screens/cart_screen.dart';
import 'screens/home_screen.dart';
import 'screens/product_detail_screen.dart';

final ValueNotifier<List<Product>> cart = ValueNotifier<List<Product>>([]);

void main() => runApp(const MiniCatalogApp());

class MiniCatalogApp extends StatelessWidget {
  const MiniCatalogApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Mini Katalog',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3949AB)),
          useMaterial3: true,
          appBarTheme: const AppBarTheme(backgroundColor: Color(0xFFF6F7FB)),
        ),
        initialRoute: '/',
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case '/':
              return MaterialPageRoute(builder: (_) => const HomeScreen());
            case '/detail':
              final product = settings.arguments as Product;
              return MaterialPageRoute(
                builder: (_) => ProductDetailScreen(product: product, onAdd: () {
                  cart.value = [...cart.value, product];
                }),
              );
            case '/cart':
              return MaterialPageRoute(builder: (_) => CartScreen(
                cartItems: cart,
                onRemove: (product) => cart.value = [...cart.value]..remove(product),
              ));
            default:
              return MaterialPageRoute(builder: (_) => const HomeScreen());
          }
        },
      );
}
