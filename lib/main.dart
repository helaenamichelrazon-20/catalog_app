import 'package:flutter/material.dart';

import 'data/sample_products.dart';
import 'models/product.dart';
import 'catalog_page.dart';
import 'product_detail_page.dart';

void main() {
  runApp(const BlushBloomApp());
}

class BlushBloomApp extends StatefulWidget {
  const BlushBloomApp({super.key});

  @override
  State<BlushBloomApp> createState() => _BlushBloomAppState();
}

class _BlushBloomAppState extends State<BlushBloomApp> {
  ThemeMode _themeMode = ThemeMode.light;

  final Color _seedColor = const Color(0xFFE88AA8);

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  void _openProduct(Product product) {
    debugPrint('Opening product: ${product.name}');

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailPage(product: product),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Blush Bloom',

      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seedColor,
          brightness: Brightness.light,
        ),
      ),

      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seedColor,
          brightness: Brightness.dark,
        ),
      ),

      themeMode: _themeMode,

      home: CatalogPage(
        items: sampleProducts,
        onToggleTheme: _toggleTheme,
        isDark: _themeMode == ThemeMode.dark,
        onProductTap: (product) {
          _openProduct(product);
        },
      ),
    );
  }
}