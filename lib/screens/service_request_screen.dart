import 'package:flutter/material.dart';
import '../widgets/service_request_card.dart';
import '../models/service_request.dart';

class ServiceRequestsScreen extends StatefulWidget {
  const ServiceRequestsScreen({super.key});

  @override
  State<ServiceRequestsScreen> createState() => _ServiceRequestsScreenState();
}

class _ServiceRequestsScreenState extends State<ServiceRequestsScreen> {
  final List<ServiceRequest> serviceRequests = [
    ServiceRequest(title: 'Fix my AC', description: 'Looking for urgent AC repair.'),
    ServiceRequest(title: 'Design a Logo', description: 'Need a logo for my new cafe.'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: serviceRequests.length,
      itemBuilder: (context, index) {
        return ServiceRequestCard(request: serviceRequests[index]);
      },
    );
  }
}
