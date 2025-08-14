import 'package:flutter/material.dart';
import '../models/favorite_manager.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  Widget build(BuildContext context) {
    final favorites = FavoriteManager.getFavorites();

    // Separate favorites into products and services
    final products =
        favorites.where((fav) => fav['type'] == 'product').toList();
    final services =
        favorites.where((fav) => fav['type'] == 'service').toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: favorites.isEmpty
          ? const Center(child: Text('No favorites yet.'))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Products Section
                  if (products.isNotEmpty) ...[
                    const Text(
                      'Products',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: products.length,
                      itemBuilder: (context, index) {
                        final product = products[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: ListTile(
                            leading: const Icon(Icons.shopping_bag,
                                color: Colors.blueAccent),
                            title: Text(product['name']),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete,
                                  color: Colors.redAccent),
                              onPressed: () {
                                _confirmRemoveFavorite(context,
                                    itemName: product['name']);
                              },
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 30),
                  ],

                  // Divider between sections
                  if (products.isNotEmpty && services.isNotEmpty)
                    const Divider(
                      thickness: 1,
                      color: Colors.grey,
                      height: 40,
                      endIndent: 20,
                      indent: 20,
                    ),

                  // Services Section
                  if (services.isNotEmpty) ...[
                    const Text(
                      'Services',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: services.length,
                      itemBuilder: (context, index) {
                        final service = services[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: ListTile(
                            leading: const Icon(Icons.build,
                                color: Colors.blueAccent),
                            title: Text(service['name']),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete,
                                  color: Colors.redAccent),
                              onPressed: () {
                                _confirmRemoveFavorite(context,
                                    itemName: service['name']);
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ],
              ),
            ),
    );
  }

  void _confirmRemoveFavorite(BuildContext context,
      {required String itemName}) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text('Remove Favorite'),
          content: const Text(
              'Are you sure you want to remove this from your favorites?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close dialog
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
              ),
              onPressed: () {
                setState(() {
                  FavoriteManager.removeFavorite(itemName);
                });
                Navigator.pop(context); // Close dialog
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Removed from favorites')),
                );
              },
              child: const Text('Remove'),
            ),
          ],
        );
      },
    );
  }
}
