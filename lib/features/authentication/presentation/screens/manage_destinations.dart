import 'package:flutter/material.dart';
import 'package:tpa/core/services/destination_service.dart';
import '../../data/models/destination_model.dart';

import 'add_destination.dart';

class ManageDestinationsScreen extends StatefulWidget {
  const ManageDestinationsScreen({super.key});

  @override
  State<ManageDestinationsScreen> createState() =>
      _ManageDestinationsScreenState();
}

class _ManageDestinationsScreenState extends State<ManageDestinationsScreen> {
  final DestinationService destinationService = DestinationService();

  List<DestinationModel> destinations = [];

  @override
  void initState() {
    super.initState();
    loadDestinations();
  }

  Future<void> loadDestinations() async {
    final data = await destinationService.getDestinations();
    setState(() {
      destinations = data;
    });
  }

  Future<void> deleteDestination(int id) async {
    await destinationService.deleteDestination(id);
    loadDestinations();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Manage Destinations")),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddDestinationScreen()),
          );

          loadDestinations();
        },
      ),

      body: destinations.isEmpty
          ? const Center(child: Text("No destinations added yet"))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: destinations.length,
              itemBuilder: (context, index) {
                final destination = destinations[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: ListTile(
                    title: Text(destination.name),
                    subtitle: Text(destination.location),

                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        deleteDestination(destination.id!);
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
