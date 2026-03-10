// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:tpa/core/services/destination_service.dart';
// import '../../data/models/destination_model.dart';
// // import '../../data/services/destination_service.dart';
// import 'destination_detail.dart';

// class DestinationExplorerScreen extends StatefulWidget {
//   const DestinationExplorerScreen({super.key});

//   @override
//   State<DestinationExplorerScreen> createState() =>
//       _DestinationExplorerScreenState();
// }

// class _DestinationExplorerScreenState extends State<DestinationExplorerScreen> {
//   final DestinationService destinationService = DestinationService();

//   List<DestinationModel> destinations = [];
//   List<DestinationModel> filteredDestinations = [];

//   final TextEditingController searchController = TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     loadDestinations();
//   }

//   Future<void> loadDestinations() async {
//     final data = await destinationService.getDestinations();
//     setState(() {
//       destinations = data;
//       filteredDestinations = data; // Initially, show all
//     });
//   }

//   void filterDestinations(String query) {
//     final lowerQuery = query.toLowerCase();
//     final filtered = destinations.where((dest) {
//       return dest.name.toLowerCase().contains(lowerQuery) ||
//           dest.location.toLowerCase().contains(lowerQuery);
//     }).toList();

//     setState(() {
//       filteredDestinations = filtered;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Explore Destinations")),

//       body: Column(
//         children: [
//           // Search bar
//           Padding(
//             padding: const EdgeInsets.all(12.0),
//             child: TextField(
//               controller: searchController,
//               decoration: InputDecoration(
//                 prefixIcon: const Icon(Icons.search),
//                 hintText: "Search destinations...",
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               onChanged: filterDestinations,
//             ),
//           ),

//           // Destination grid
//           Expanded(
//             child: filteredDestinations.isEmpty
//                 ? const Center(child: Text("No destinations found"))
//                 : GridView.builder(
//                     padding: const EdgeInsets.all(16),
//                     gridDelegate:
//                         const SliverGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: 2,
//                           mainAxisSpacing: 16,
//                           crossAxisSpacing: 16,
//                           childAspectRatio: 0.9,
//                         ),
//                     itemCount: filteredDestinations.length,
//                     itemBuilder: (context, index) {
//                       final destination = filteredDestinations[index];

//                       return Card(
//                         child: InkWell(
//                           onTap: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (_) => DestinationDetailScreen(
//                                   destination: destination,
//                                 ),
//                               ),
//                             );
//                           },
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               // Image
//                               Expanded(
//                                 child: destination.imagePath.isNotEmpty
//                                     ? Image.file(
//                                         File(destination.imagePath),
//                                         width: double.infinity,
//                                         fit: BoxFit.cover,
//                                       )
//                                     : Container(
//                                         color: Colors.grey[300],
//                                         child: const Center(
//                                           child: Icon(Icons.image),
//                                         ),
//                                       ),
//                               ),

//                               // Name + location
//                               Padding(
//                                 padding: const EdgeInsets.all(10),
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       destination.name,
//                                       style: const TextStyle(
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                     const SizedBox(height: 4),
//                                     Text(
//                                       destination.location,
//                                       style: const TextStyle(
//                                         color: Colors.grey,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:tpa/core/services/destination_service.dart';
import '../../data/models/destination_model.dart';
// import '../../data/services/destination_service.dart';
import 'destination_detail.dart';

class DestinationExplorerScreen extends StatefulWidget {
  const DestinationExplorerScreen({super.key});

  @override
  State<DestinationExplorerScreen> createState() =>
      _DestinationExplorerScreenState();
}

class _DestinationExplorerScreenState extends State<DestinationExplorerScreen> {
  final DestinationService destinationService = DestinationService();

  List<DestinationModel> destinations = [];
  List<DestinationModel> filteredDestinations = [];

  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadDestinations();
  }

  Future<void> loadDestinations() async {
    final data = await destinationService.getDestinations();
    setState(() {
      destinations = data;
      filteredDestinations = data; // Initially show all
    });
  }

  void filterDestinations(String query) {
    final lowerQuery = query.toLowerCase();
    final filtered = destinations.where((dest) {
      return dest.name.toLowerCase().contains(lowerQuery) ||
          dest.location.toLowerCase().contains(lowerQuery);
    }).toList();

    setState(() {
      filteredDestinations = filtered;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Explore Destinations")),

      body: Column(
        children: [
          // Search bar with clear button
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: "Search destinations...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                suffixIcon: searchController.text.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          searchController.clear();
                          filterDestinations('');
                        },
                      ),
              ),
              onChanged: filterDestinations,
            ),
          ),

          // Destination grid
          Expanded(
            child: filteredDestinations.isEmpty
                ? const Center(child: Text("No destinations found"))
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          childAspectRatio: 0.9,
                        ),
                    itemCount: filteredDestinations.length,
                    itemBuilder: (context, index) {
                      final destination = filteredDestinations[index];

                      return Card(
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DestinationDetailScreen(
                                  destination: destination,
                                ),
                              ),
                            );
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Image
                              Expanded(
                                child: destination.imagePath.isNotEmpty
                                    ? Image.file(
                                        File(destination.imagePath),
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                      )
                                    : Container(
                                        color: Colors.grey[300],
                                        child: const Center(
                                          child: Icon(Icons.image),
                                        ),
                                      ),
                              ),

                              // Name + location
                              Padding(
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      destination.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      destination.location,
                                      style: const TextStyle(
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
