import 'package:flutter/material.dart';
import 'package:service_provider/models/favorite_manager.dart';
import '../models/product.dart';
import '../screens/product_detail_screen.dart';

class ProductCard extends StatefulWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailScreen(product: widget.product),
          ),
        );
      },
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 6,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.shopping_bag,
                  size: 40, color: Colors.blueAccent),
              const SizedBox(height: 10),
              Text(
                widget.product.name,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 5),
              Text(
                widget.product.price,
                style: TextStyle(color: Colors.grey[600]),
              ),
              const SizedBox(height: 10),
              IconButton(
                icon: Icon(
                  FavoriteManager.isFavorite(widget.product.name)
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: Colors.blueAccent,
                ),
                onPressed: () {
                  setState(() {
                    if (FavoriteManager.isFavorite(widget.product.name)) {
                      FavoriteManager.removeFavorite(widget.product.name);
                    } else {
                      FavoriteManager.addFavorite(
                          widget.product.name, 'product');
                    }
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
