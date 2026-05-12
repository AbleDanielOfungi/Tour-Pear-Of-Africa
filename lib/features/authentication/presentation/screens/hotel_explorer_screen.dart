import 'dart:io';

import 'package:flutter/material.dart';
import 'package:tpa/core/services/hotel_service.dart';
import 'package:tpa/features/authentication/data/models/hotel_model.dart';
import 'package:tpa/features/authentication/presentation/provider/url_launcher.dart';

// class HotelExplorerScreen extends StatefulWidget {
//   const HotelExplorerScreen({super.key});

//   @override
//   State<HotelExplorerScreen> createState() => _HotelExplorerScreenState();
// }

// class _HotelExplorerScreenState extends State<HotelExplorerScreen> {
//   final HotelService service = HotelService();
//   List<HotelModel> hotels = [];

//   @override
//   void initState() {
//     super.initState();
//     load();
//   }

//   Future<void> load() async {
//     hotels = await service.getHotels();
//     setState(() {});
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Hotels & Lodges")),
//       body: ListView.builder(
//         itemCount: hotels.length,
//         itemBuilder: (_, i) {
//           final h = hotels[i];

//           return Card(
//             color: Colors.white10,
//             margin: const EdgeInsets.all(10),
//             child: Padding(
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   if (h.imagePath.isNotEmpty)
//   ClipRRect(
//     borderRadius: BorderRadius.circular(12),
//     child: Image.file(
//       File(h.imagePath),
//       height: 150,
//       width: double.infinity,
//       fit: BoxFit.cover,
//     ),
//   )
// else
//   Container(
//     height: 150,
//     decoration: BoxDecoration(
//       color: Colors.grey[800],
//       borderRadius: BorderRadius.circular(12),
//     ),
//     child: const Center(
//       child: Icon(Icons.hotel, size: 40, color: Colors.white54),
//     ),
//   ),
//                   Text(h.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                   Text(h.location, style: const TextStyle(color: Colors.white70)),
//                   const SizedBox(height: 8),
//                   Text(h.description),
//                   const SizedBox(height: 10),

//                   Row(
//                     children: [
//                       ElevatedButton.icon(
//                         icon: const Icon(Icons.phone),
//                         label: const Text("Call"),
//                         onPressed: () => launchPhone(h.phone),
//                       ),

//                       const SizedBox(width: 10),

//                       ElevatedButton.icon(
//                         icon: const Icon(Icons.chat),
//                         label: const Text("WhatsApp"),
//                         onPressed: () => launchWhatsApp(h.whatsapp),
//                       ),
//                     ],
//                   )
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }


import 'dart:io';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:tpa/core/services/hotel_service.dart';


class HotelExplorerScreen extends StatefulWidget {
  const HotelExplorerScreen({super.key});

  @override
  State<HotelExplorerScreen> createState() => _HotelExplorerScreenState();
}

class _HotelExplorerScreenState extends State<HotelExplorerScreen> {
  final HotelService service = HotelService();

  List<HotelModel> allHotels = [];
  List<HotelModel> filteredHotels = [];

  final TextEditingController searchController = TextEditingController();

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadHotels();
  }

  Future<void> loadHotels() async {
    final data = await service.getHotels();

    setState(() {
      allHotels = data;
      filteredHotels = data;
      loading = false;
    });
  }

  void filterHotels(String query) {
    final lowerQuery = query.toLowerCase();

    final results = allHotels.where((hotel) {
      return hotel.name.toLowerCase().contains(lowerQuery) ||
          hotel.location.toLowerCase().contains(lowerQuery) ||
          hotel.category.toLowerCase().contains(lowerQuery);
    }).toList();

    setState(() {
      filteredHotels = results;
    });
  }

  Future<void> openWhatsApp(String number) async {
    final url = Uri.parse("https://wa.me/$number");

    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  Future<void> makeCall(String number) async {
    final url = Uri.parse("tel:$number");

    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  Widget buildHotelCard(HotelModel h) {
    return Card(
      color: Colors.white10,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      margin: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// IMAGE
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
            child: h.imagePath.isNotEmpty
                ? Image.file(
                    File(h.imagePath),
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  )
                : Container(
                    height: 160,
                    color: Colors.grey[800],
                    child: const Center(
                      child: Icon(Icons.hotel, size: 40),
                    ),
                  ),
          ),

          /// DETAILS
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  h.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  h.location,
                  style: const TextStyle(color: Colors.white70),
                ),

                const SizedBox(height: 6),

                Text(
                  h.priceRange,
                  style: const TextStyle(
                    color: Colors.greenAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  h.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white60),
                ),

                const SizedBox(height: 12),

                /// ACTION BUTTONS
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.call),
                        label: const Text("Call"),
                        onPressed: () => makeCall(h.phone),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.chat),
                        label: const Text("WhatsApp"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                        ),
                        onPressed: () => openWhatsApp(h.whatsapp),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hotels & Lodges"),
      ),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                /// SEARCH BAR
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: TextField(
                    controller: searchController,
                    onChanged: filterHotels,
                    decoration: InputDecoration(
                      hintText: "Search hotels, lodges, locations...",
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      suffixIcon: searchController.text.isEmpty
                          ? null
                          : IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                searchController.clear();
                                filterHotels("");
                              },
                            ),
                    ),
                  ),
                ),

                /// LIST
                Expanded(
                  child: filteredHotels.isEmpty
                      ? const Center(child: Text("No hotels found"))
                      : ListView.builder(
                          padding: const EdgeInsets.all(12),
                          itemCount: filteredHotels.length,
                          itemBuilder: (context, index) {
                            final h = filteredHotels[index];
                            return buildHotelCard(h);
                          },
                        ),
                ),
              ],
            ),
    );
  }
}