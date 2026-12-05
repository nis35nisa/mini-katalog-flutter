import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/product.dart';

class CatalogService {
  Future<List<Product>> loadProducts() async {
    final jsonText = await rootBundle.loadString('assets/products.json');
    final List<dynamic> rows = jsonDecode(jsonText) as List<dynamic>;
    return rows
        .map((row) => Product.fromJson(row as Map<String, dynamic>))
        .toList();
  }
}
