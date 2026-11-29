import 'package:flutter/material.dart';

import 'models/product.dart';
import 'widgets/product_tile.dart';
import 'widgets/product_card.dart';

class CatalogPage extends StatelessWidget {
  const CatalogPage({
    super.key,
    required this.items,
    required this.onToggleTheme,
    required this.isDark,
    required this.onProductTap,
  });

  final List<Product> items;
  final VoidCallback onToggleTheme;
  final bool isDark;
  final Function(Product) onProductTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Blush Bloom 🌸',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: onToggleTheme,
            tooltip: 'Toggle Theme',
            icon: Icon(
              isDark ? Icons.light_mode : Icons.dark_mode,
            ),
          ),
        ],
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;

          if (width < 600) {
            return ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final product = items[index];

                return ProductTile(
                  product: product,
                  onTap: () {
                    debugPrint('Tile tapped: ${product.name}');
                    onProductTap(product);
                  },
                );
              },
            );
          }

          final columns = width < 840 ? 2 : 3;

          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate:
            SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.72,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final product = items[index];

              return ProductCard(
                product: product,
                onTap: () {
                  debugPrint('Card tapped: ${product.name}');
                  onProductTap(product);
                },
              );
            },
          );
        },
      ),
    );
  }
}