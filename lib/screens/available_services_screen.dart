import 'package:flutter/material.dart';
import 'package:service_provider/widgets/available_services_card.dart';
import '../models/service.dart'; // You'll need a simple Service model

class AvailableServicesScreen extends StatelessWidget {
  const AvailableServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Service> availableServices = [
      Service(
          title: 'Logo Design Service',
          description: 'Professional logos for your brand.'),
      Service(
          title: 'Website Development',
          description: 'Custom websites built fast.'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Available Services')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: availableServices.length,
        itemBuilder: (context, index) {
          return AvailableServiceCard(service: availableServices[index]);
        },
      ),
    );
  }
}
