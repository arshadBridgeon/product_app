import 'package:flutter/material.dart';
import 'product_card.dart';

class ProductHorizontalList extends StatelessWidget {
  final List products;

  const ProductHorizontalList({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 260,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.all(12),
        itemCount: products.length,
        itemBuilder: (_, index) {
          return ProductCard(product: products[index]);
        },
      ),
    );
  }
}
