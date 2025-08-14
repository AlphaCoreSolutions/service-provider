import 'package:flutter/material.dart';
import '../models/favorite_manager.dart';
import '../models/service.dart'; // New service model if needed

class AvailableServiceCard extends StatefulWidget {
  final Service service;

  const AvailableServiceCard({super.key, required this.service});

  @override
  State<AvailableServiceCard> createState() => _AvailableServiceCardState();
}

class _AvailableServiceCardState extends State<AvailableServiceCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.blueAccent.withOpacity(0.1),
              child:
                  const Icon(Icons.design_services, color: Colors.blueAccent),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.service.title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.service.description,
                    style: TextStyle(color: Colors.grey[600]),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(
                FavoriteManager.isFavorite(widget.service.title)
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: Colors.blueAccent,
              ),
              onPressed: () {
                setState(() {
                  if (FavoriteManager.isFavorite(widget.service.title)) {
                    FavoriteManager.removeFavorite(widget.service.title);
                  } else {
                    FavoriteManager.addFavorite(
                        widget.service.title, 'service');
                  }
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
