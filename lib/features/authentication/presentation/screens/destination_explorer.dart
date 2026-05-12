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
//       filteredDestinations = data; // Initially show all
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
//           // Search bar with clear button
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
//                 suffixIcon: searchController.text.isEmpty
//                     ? null
//                     : IconButton(
//                         icon: const Icon(Icons.clear),
//                         onPressed: () {
//                           searchController.clear();
//                           filterDestinations('');
//                         },
//                       ),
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
import 'package:provider/provider.dart';

import 'package:tpa/core/services/destination_service.dart';
import 'package:tpa/core/services/like_service.dart';
import 'package:tpa/features/authentication/presentation/provider/auth_provider.dart';

import '../../data/models/destination_model.dart';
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
  List<DestinationModel> filtered = [];

  final TextEditingController searchController = TextEditingController();

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final data = await destinationService.getDestinations();

    setState(() {
      destinations = data;
      filtered = data;
      loading = false;
    });
  }

  void filter(String query) {
    final q = query.toLowerCase();

    setState(() {
      filtered = destinations.where((d) {
        return d.name.toLowerCase().contains(q) ||
            d.location.toLowerCase().contains(q);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<AuthProvider>(context, listen: false).currentUser;
    final userId = user?.id ?? 0;

    return Scaffold(
      appBar: AppBar(title: const Text("Explore Destinations")),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                /// SEARCH BAR
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: TextField(
                    controller: searchController,
                    onChanged: filter,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.search),
                      hintText: "Search destinations...",
                      filled: true,
                      fillColor: Colors.white10,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      suffixIcon: searchController.text.isEmpty
                          ? null
                          : IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                searchController.clear();
                                filter("");
                              },
                            ),
                    ),
                  ),
                ),

                /// GRID
                Expanded(
                  child: filtered.isEmpty
                      ? const Center(child: Text("No destinations found"))
                      : GridView.builder(
                          padding: const EdgeInsets.all(12),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                                childAspectRatio: 0.85,
                              ),
                          itemCount: filtered.length,
                          itemBuilder: (context, index) {
                            final dest = filtered[index];

                            return FutureBuilder<bool>(
                              future: LikeService.isLiked(userId, dest.id!),
                              builder: (context, snapshot) {
                                final isLiked = snapshot.data ?? false;

                                return Card(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Stack(
                                    children: [
                                      /// MAIN TAP AREA
                                      InkWell(
                                        borderRadius: BorderRadius.circular(14),
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) =>
                                                  DestinationDetailScreen(
                                                    destination: dest,
                                                  ),
                                            ),
                                          );
                                        },
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            /// IMAGE
                                            Expanded(
                                              child: ClipRRect(
                                                borderRadius:
                                                    const BorderRadius.vertical(
                                                      top: Radius.circular(14),
                                                    ),
                                                child: dest.imagePath.isNotEmpty
                                                    ? Image.file(
                                                        File(dest.imagePath),
                                                        width: double.infinity,
                                                        fit: BoxFit.cover,
                                                      )
                                                    : Container(
                                                        color: Colors.white10,
                                                        child: const Icon(
                                                          Icons.image,
                                                        ),
                                                      ),
                                              ),
                                            ),

                                            /// TEXT
                                            Padding(
                                              padding: const EdgeInsets.all(8),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    dest.name,
                                                    style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 4),
                                                  Text(
                                                    dest.location,
                                                    style: const TextStyle(
                                                      fontSize: 12,
                                                      color: Colors.white70,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      /// ❤️ LIKE BUTTON
                                      Positioned(
                                        top: 8,
                                        right: 8,
                                        child: GestureDetector(
                                          onTap: () async {
                                            if (isLiked) {
                                              await LikeService.unlike(
                                                userId,
                                                dest.id!,
                                              );
                                            } else {
                                              await LikeService.like(
                                                userId,
                                                dest.id!,
                                              );
                                            }

                                            setState(() {});
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.all(6),
                                            decoration: BoxDecoration(
                                              color: Colors.black54,
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                            child: Icon(
                                              isLiked
                                                  ? Icons.favorite
                                                  : Icons.favorite_border,
                                              size: 18,
                                              color: Colors.redAccent,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }
}
