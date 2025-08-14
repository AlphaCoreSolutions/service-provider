import 'package:flutter/material.dart';
import 'package:service_provider/screens/service_request_screen.dart';
import 'available_services_screen.dart'; // 👈 New import
import 'marketplace_screen.dart';
import 'orders_screen.dart';
import 'favorites_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    ServiceRequestsScreen(),
    AvailableServicesScreen(), // 👈 New screen added
    MarketplaceScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _goToOrdersScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const OrdersScreen()),
    );
  }

  void _goToFavoritesScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const FavoritesScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),
      appBar: AppBar(
        title: const Text('Alpha Service'),
        centerTitle: true,
      ),
      body: _screens[_selectedIndex],
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 'ordersBtn',
            backgroundColor: Colors.blueAccent,
            child: const Icon(Icons.shopping_cart),
            onPressed: _goToOrdersScreen,
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: 'favoritesBtn',
            backgroundColor: Colors.pinkAccent,
            child: const Icon(Icons.favorite),
            onPressed: _goToFavoritesScreen,
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment),
            label: 'Requests', // Services Requests tab
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.design_services),
            label: 'Services', // Available Services tab
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.store),
            label: 'Marketplace', // Products tab
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blueAccent,
        onTap: _onItemTapped,
      ),
    );
  }
}
