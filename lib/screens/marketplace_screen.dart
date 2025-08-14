import 'package:flutter/material.dart';
import '../widgets/product_card.dart';
import '../models/product.dart';

class MarketplaceScreen extends StatefulWidget {
  const MarketplaceScreen({super.key});

  @override
  State<MarketplaceScreen> createState() => _MarketplaceScreenState();
}

class _MarketplaceScreenState extends State<MarketplaceScreen> {
  final List<Product> products = [
    Product(name: 'Cleaning Service', price: '50 JOD'),
    Product(name: 'Home Repair Kit', price: '20 JOD'),
    Product(name: 'Plumbing Tools', price: '35 JOD'),
    Product(name: 'Graphic Design Package', price: '100 JOD'),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        return ProductCard(product: products[index]);
      },
    );
  }
}
