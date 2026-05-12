// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:tpa/features/authentication/data/models/agency_model.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:tpa/core/services/agency_service.dart';


// class AgencyExplorerScreen extends StatefulWidget {
//   const AgencyExplorerScreen({super.key});

//   @override
//   State<AgencyExplorerScreen> createState() =>
//       _AgencyExplorerScreenState();
// }

// class _AgencyExplorerScreenState extends State<AgencyExplorerScreen> {
//   final AgencyService service = AgencyService();

//   List<AgencyModel> allAgencies = [];
//   List<AgencyModel> filteredAgencies = [];

//   final TextEditingController searchController = TextEditingController();

//   bool loading = true;

//   @override
//   void initState() {
//     super.initState();
//     loadAgencies();
//   }

//   Future<void> loadAgencies() async {
//     final data = await service.getAgencies();

//     setState(() {
//       allAgencies = data;
//       filteredAgencies = data;
//       loading = false;
//     });
//   }

//   void filter(String query) {
//     final q = query.toLowerCase();

//     final results = allAgencies.where((a) {
//       return a.name.toLowerCase().contains(q) ||
//           a.location.toLowerCase().contains(q) ||
//           a.services.toLowerCase().contains(q);
//     }).toList();

//     setState(() => filteredAgencies = results);
//   }

//   Future<void> openWhatsApp(String number) async {
//     final url = Uri.parse("https://wa.me/$number");
//     if (await canLaunchUrl(url)) {
//       await launchUrl(url);
//     }
//   }

//   Future<void> call(String number) async {
//     final url = Uri.parse("tel:$number");
//     if (await canLaunchUrl(url)) {
//       await launchUrl(url);
//     }
//   }

//   Future<void> openWebsite(String urlStr) async {
//     final url = Uri.parse(urlStr);
//     if (await canLaunchUrl(url)) {
//       await launchUrl(url);
//     }
//   }

//   Widget buildCard(AgencyModel a) {
//     return Card(
//       color: Colors.white10,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16),
//       ),
//       margin: const EdgeInsets.only(bottom: 16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// IMAGE
//           ClipRRect(
//             borderRadius:
//                 const BorderRadius.vertical(top: Radius.circular(16)),
//             child: a.imagePath.isNotEmpty
//                 ? Image.file(
//                     File(a.imagePath),
//                     height: 180,
//                     width: double.infinity,
//                     fit: BoxFit.cover,
//                   )
//                 : Container(
//                     height: 180,
//                     color: Colors.grey[800],
//                     child: const Center(child: Icon(Icons.business)),
//                   ),
//           ),

//           /// DETAILS
//           Padding(
//             padding: const EdgeInsets.all(14),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   a.name,
//                   style: const TextStyle(
//                     fontSize: 17,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),

//                 const SizedBox(height: 6),

//                 Text(
//                   a.location,
//                   style: const TextStyle(color: Colors.white70),
//                 ),

//                 const SizedBox(height: 8),

//                 Text(
//                   a.description,
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                   style: const TextStyle(color: Colors.white60),
//                 ),

//                 const SizedBox(height: 10),

//                 /// SERVICES CHIP
//                 Wrap(
//                   spacing: 6,
//                   children: a.services.split(',').map((s) {
//                     return Chip(
//                       label: Text(s.trim()),
//                       backgroundColor: Colors.green.withOpacity(0.2),
//                     );
//                   }).toList(),
//                 ),

//                 const SizedBox(height: 12),

//                 /// ACTIONS
//                 Row(
//                   children: [
//                     Expanded(
//                       child: ElevatedButton.icon(
//                         icon: const Icon(Icons.call),
//                         label: const Text("Call"),
//                         onPressed: () => call(a.phone),
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                     Expanded(
//                       child: ElevatedButton.icon(
//                         icon: const Icon(Icons.chat),
//                         label: const Text("WhatsApp"),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.green,
//                         ),
//                         onPressed: () => openWhatsApp(a.whatsapp),
//                       ),
//                     ),
//                   ],
//                 ),

//                 if (a.website != null && a.website!.isNotEmpty) ...[
//                   const SizedBox(height: 8),
//                   ElevatedButton.icon(
//                     icon: const Icon(Icons.public),
//                     label: const Text("Visit Website"),
//                     onPressed: () => openWebsite(a.website!),
//                   ),
//                 ],
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Travel Agencies")),

//       body: loading
//           ? const Center(child: CircularProgressIndicator())
//           : Column(
//               children: [
//                 /// SEARCH
//                 Padding(
//                   padding: const EdgeInsets.all(12),
//                   child: TextField(
//                     controller: searchController,
//                     onChanged: filter,
//                     decoration: InputDecoration(
//                       hintText: "Search agencies...",
//                       prefixIcon: const Icon(Icons.search),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                   ),
//                 ),

//                 /// LIST
//                 Expanded(
//                   child: filteredAgencies.isEmpty
//                       ? const Center(child: Text("No agencies found"))
//                       : ListView.builder(
//                           padding: const EdgeInsets.all(12),
//                           itemCount: filteredAgencies.length,
//                           itemBuilder: (context, index) {
//                             return buildCard(filteredAgencies[index]);
//                           },
//                         ),
//                 ),
//               ],
//             ),
//     );
//   }
// }


import 'dart:io';
import 'package:flutter/material.dart';
import 'package:tpa/features/authentication/data/models/agency_model.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:tpa/core/services/agency_service.dart';


class AgencyExplorerScreen extends StatefulWidget {
  const AgencyExplorerScreen({super.key});

  @override
  State<AgencyExplorerScreen> createState() =>
      _AgencyExplorerScreenState();
}

class _AgencyExplorerScreenState extends State<AgencyExplorerScreen> {
  final AgencyService service = AgencyService();

  List<AgencyModel> allAgencies = [];
  List<AgencyModel> filteredAgencies = [];

  final TextEditingController searchController = TextEditingController();

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadAgencies();
  }

  /// =========================
  /// LOAD DATA
  /// =========================
  Future<void> loadAgencies() async {
    final data = await service.getAgencies();

    setState(() {
      allAgencies = data;
      filteredAgencies = data;
      loading = false;
    });
  }

  /// =========================
  /// FILTER
  /// =========================
  void filter(String query) {
    final q = query.toLowerCase();

    final results = allAgencies.where((a) {
      return a.name.toLowerCase().contains(q) ||
          a.location.toLowerCase().contains(q) ||
          a.services.toLowerCase().contains(q);
    }).toList();

    setState(() => filteredAgencies = results);
  }

  /// =========================
  /// ACTIONS
  /// =========================
  Future<void> openWhatsApp(String number) async {
    final url = Uri.parse("https://wa.me/$number");
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  Future<void> call(String number) async {
    final url = Uri.parse("tel:$number");
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  Future<void> openWebsite(String urlStr) async {
    final url = Uri.parse(urlStr);
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  /// =========================
  /// POPUP DETAILS
  /// =========================
  void showAgencyDetails(AgencyModel a) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.7,
          minChildSize: 0.5,
          maxChildSize: 0.9,
          builder: (context, scrollController) {
            return SingleChildScrollView(
              controller: scrollController,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// IMAGE
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: a.imagePath.isNotEmpty
                        ? Image.file(
                            File(a.imagePath),
                            height: 180,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          )
                        : Container(
                            height: 180,
                            color: Colors.grey[800],
                            child: const Center(
                              child: Icon(Icons.business, size: 40),
                            ),
                          ),
                  ),

                  const SizedBox(height: 16),

                  /// NAME
                  Text(
                    a.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  /// LOCATION
                  Text(
                    a.location,
                    style: const TextStyle(color: Colors.white70),
                  ),

                  const SizedBox(height: 12),

                  /// DESCRIPTION
                  const Text(
                    "About",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    a.description,
                    style: const TextStyle(color: Colors.white70),
                  ),

                  const SizedBox(height: 16),

                  /// SERVICES
                  const Text(
                    "Services",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),

                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: a.services.split(',').map((s) {
                      return Chip(
                        label: Text(s.trim()),
                        backgroundColor: Colors.green.withOpacity(0.2),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 20),

                  /// ACTIONS
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.call),
                          label: const Text("Call"),
                          onPressed: () => call(a.phone),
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
                          onPressed: () => openWhatsApp(a.whatsapp),
                        ),
                      ),
                    ],
                  ),

                  if (a.website != null && a.website!.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.public),
                        label: const Text("Visit Website"),
                        onPressed: () => openWebsite(a.website!),
                      ),
                    ),
                  ],

                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        );
      },
    );
  }

  /// =========================
  /// CARD (CLEAN VERSION)
  /// =========================
  Widget buildCard(AgencyModel a) {
    return GestureDetector(
      onTap: () => showAgencyDetails(a),
      child: Card(
        color: Colors.white10,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        margin: const EdgeInsets.only(bottom: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// IMAGE
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
              child: a.imagePath.isNotEmpty
                  ? Image.file(
                      File(a.imagePath),
                      height: 140,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    )
                  : Container(
                      height: 140,
                      color: Colors.grey[800],
                      child: const Center(
                        child: Icon(Icons.business),
                      ),
                    ),
            ),

            /// BASIC INFO ONLY
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    a.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    a.location,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// =========================
  /// UI
  /// =========================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Travel Agencies")),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                /// SEARCH
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: TextField(
                    controller: searchController,
                    onChanged: filter,
                    decoration: InputDecoration(
                      hintText: "Search agencies...",
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),

                /// LIST
                Expanded(
                  child: filteredAgencies.isEmpty
                      ? const Center(child: Text("No agencies found"))
                      : ListView.builder(
                          padding: const EdgeInsets.all(12),
                          itemCount: filteredAgencies.length,
                          itemBuilder: (context, index) {
                            return buildCard(filteredAgencies[index]);
                          },
                        ),
                ),
              ],
            ),
    );
  }
}