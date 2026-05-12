// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:tpa/core/services/hotel_service.dart';
// import 'package:tpa/core/utils/media_picker.dart';
// import 'package:tpa/features/authentication/data/models/hotel_model.dart';

// class ManageHotelsScreen extends StatefulWidget {
//   const ManageHotelsScreen({super.key});

//   @override
//   State<ManageHotelsScreen> createState() => _ManageHotelsScreenState();
// }

// class _ManageHotelsScreenState extends State<ManageHotelsScreen> {
//   final HotelService service = HotelService();
//   List<HotelModel> hotels = [];

//   @override
//   void initState() {
//     super.initState();
//     loadHotels();
//   }

//   Future<void> loadHotels() async {
//     final data = await service.getHotels();
//     setState(() => hotels = data);
//   }

//   void openAddEditDialog({HotelModel? hotel}) {
//     final nameController = TextEditingController(text: hotel?.name);
//     final locationController = TextEditingController(text: hotel?.location);
//     final descriptionController =
//         TextEditingController(text: hotel?.description);
//     final phoneController = TextEditingController(text: hotel?.phone);
//     final whatsappController = TextEditingController(text: hotel?.whatsapp);
//     final priceController = TextEditingController(text: hotel?.priceRange);

//     File? selectedImage;

//     showDialog(
//       context: context,
//       builder: (_) {
//         return StatefulBuilder(
//           builder: (context, setStateDialog) {
//             return AlertDialog(
//               title: Text(hotel == null ? "Add Hotel" : "Edit Hotel"),
//               content: SingleChildScrollView(
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     TextField(
//                       controller: nameController,
//                       decoration:
//                           const InputDecoration(labelText: "Hotel Name"),
//                     ),
//                     const SizedBox(height: 10),

//                     TextField(
//                       controller: locationController,
//                       decoration:
//                           const InputDecoration(labelText: "Location"),
//                     ),
//                     const SizedBox(height: 10),

//                     TextField(
//                       controller: descriptionController,
//                       maxLines: 3,
//                       decoration:
//                           const InputDecoration(labelText: "Description"),
//                     ),
//                     const SizedBox(height: 10),

//                     TextField(
//                       controller: phoneController,
//                       decoration:
//                           const InputDecoration(labelText: "Phone Number"),
//                     ),
//                     const SizedBox(height: 10),

//                     TextField(
//                       controller: whatsappController,
//                       decoration:
//                           const InputDecoration(labelText: "WhatsApp Number"),
//                     ),
//                     const SizedBox(height: 10),

//                     TextField(
//                       controller: priceController,
//                       decoration:
//                           const InputDecoration(labelText: "Price Range"),
//                     ),

//                     const SizedBox(height: 20),

//                     /// IMAGE PICKER
//                     ElevatedButton.icon(
//                       icon: const Icon(Icons.image),
//                       label: const Text("Upload Image"),
//                       onPressed: () async {
//                         selectedImage = await MediaPicker.pickImage();
//                         setStateDialog(() {});
//                       },
//                     ),

//                     const SizedBox(height: 10),

//                     /// IMAGE PREVIEW
//                     if (selectedImage != null)
//                       Image.file(selectedImage!, height: 120)
//                     else if (hotel != null &&
//                         hotel.imagePath.isNotEmpty)
//                       Image.file(File(hotel.imagePath), height: 120),

//                     const SizedBox(height: 10),
//                   ],
//                 ),
//               ),
//               actions: [
//                 TextButton(
//                   onPressed: () => Navigator.pop(context),
//                   child: const Text("Cancel"),
//                 ),

//                 ElevatedButton(
//                   onPressed: () async {
//                     final newHotel = HotelModel(
//                       id: hotel?.id,
//                       name: nameController.text.trim(),
//                       location: locationController.text.trim(),
//                       description: descriptionController.text.trim(),
//                       imagePath:
//                           selectedImage?.path ??
//                           hotel?.imagePath ??
//                           "",
//                       phone: phoneController.text.trim(),
//                       whatsapp: whatsappController.text.trim(),
//                       priceRange: priceController.text.trim(),
//                       category: "Hotel",
//                     );

//                     if (hotel == null) {
//                       await service.addHotel(newHotel);
//                     } else {
//                       await service.updateHotel(newHotel);
//                     }

//                     Navigator.pop(context);
//                     loadHotels();
//                   },
//                   child: const Text("Save"),
//                 ),
//               ],
//             );
//           },
//         );
//       },
//     );
//   }

//   Future<void> deleteHotel(int id) async {
//     await service.deleteHotel(id);
//     loadHotels();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Manage Hotels")),

//       floatingActionButton: FloatingActionButton(
//         onPressed: () => openAddEditDialog(),
//         child: const Icon(Icons.add),
//       ),

//       body: hotels.isEmpty
//           ? const Center(child: Text("No hotels added yet"))
//           : ListView.builder(
//               padding: const EdgeInsets.all(12),
//               itemCount: hotels.length,
//               itemBuilder: (context, index) {
//                 final h = hotels[index];

//                 return Card(
//                   color: Colors.white10,
//                   margin: const EdgeInsets.only(bottom: 12),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(14),
//                   ),
//                   child: Padding(
//                     padding: const EdgeInsets.all(10),
//                     child: Row(
//                       children: [
//                         /// IMAGE
//                         ClipRRect(
//                           borderRadius: BorderRadius.circular(10),
//                           child: h.imagePath.isNotEmpty
//                               ? Image.file(
//                                   File(h.imagePath),
//                                   width: 80,
//                                   height: 80,
//                                   fit: BoxFit.cover,
//                                 )
//                               : Container(
//                                   width: 80,
//                                   height: 80,
//                                   color: Colors.grey[800],
//                                   child: const Icon(Icons.hotel),
//                                 ),
//                         ),

//                         const SizedBox(width: 12),

//                         /// DETAILS
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 h.name,
//                                 style: const TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 16,
//                                 ),
//                               ),
//                               const SizedBox(height: 4),
//                               Text(
//                                 h.location,
//                                 style:
//                                     const TextStyle(color: Colors.white70),
//                               ),
//                               const SizedBox(height: 4),
//                               Text(
//                                 h.priceRange,
//                                 style: const TextStyle(
//                                   color: Colors.greenAccent,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),

//                         /// ACTIONS
//                         Column(
//                           children: [
//                             IconButton(
//                               icon: const Icon(Icons.edit),
//                               onPressed: () =>
//                                   openAddEditDialog(hotel: h),
//                             ),
//                             IconButton(
//                               icon: const Icon(Icons.delete, color: Colors.red),
//                               onPressed: () => deleteHotel(h.id!),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//     );
//   }
// }

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:tpa/core/services/hotel_service.dart';
import 'package:tpa/core/utils/media_picker.dart';
import 'package:tpa/features/authentication/data/models/hotel_model.dart';
// import 'package:tpa/features/hotels/data/hotel_model.dart';

class ManageHotelsScreen extends StatefulWidget {
  const ManageHotelsScreen({super.key});

  @override
  State<ManageHotelsScreen> createState() => _ManageHotelsScreenState();
}

class _ManageHotelsScreenState extends State<ManageHotelsScreen> {
  final HotelService service = HotelService();

  List<HotelModel> allHotels = [];
  List<HotelModel> filteredHotels = [];

  final TextEditingController searchController = TextEditingController();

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
    });
  }

  /// 🔍 FILTER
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

  /// ADD / EDIT
  void openAddEditDialog({HotelModel? hotel}) {
    final nameController = TextEditingController(text: hotel?.name);
    final locationController = TextEditingController(text: hotel?.location);
    final descriptionController = TextEditingController(
      text: hotel?.description,
    );
    final phoneController = TextEditingController(text: hotel?.phone);
    final whatsappController = TextEditingController(text: hotel?.whatsapp);
    final priceController = TextEditingController(text: hotel?.priceRange);

    File? selectedImage;

    showDialog(
      context: context,
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              title: Text(hotel == null ? "Add Hotel" : "Edit Hotel"),
              content: SingleChildScrollView(
                child: Column(
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: "Hotel Name",
                      ),
                    ),
                    const SizedBox(height: 10),

                    TextField(
                      controller: locationController,
                      decoration: const InputDecoration(labelText: "Location"),
                    ),
                    const SizedBox(height: 10),

                    TextField(
                      controller: descriptionController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: "Description",
                      ),
                    ),
                    const SizedBox(height: 10),

                    TextField(
                      controller: phoneController,
                      decoration: const InputDecoration(labelText: "Phone"),
                    ),
                    const SizedBox(height: 10),

                    TextField(
                      controller: whatsappController,
                      decoration: const InputDecoration(labelText: "WhatsApp"),
                    ),
                    const SizedBox(height: 10),

                    TextField(
                      controller: priceController,
                      decoration: const InputDecoration(
                        labelText: "Price Range",
                      ),
                    ),

                    const SizedBox(height: 15),

                    /// IMAGE PICKER
                    ElevatedButton.icon(
                      icon: const Icon(Icons.image),
                      label: const Text("Upload Image"),
                      onPressed: () async {
                        selectedImage = await MediaPicker.pickImage();
                        setStateDialog(() {});
                      },
                    ),

                    const SizedBox(height: 10),

                    /// PREVIEW
                    if (selectedImage != null)
                      Image.file(selectedImage!, height: 120)
                    else if (hotel != null && hotel.imagePath.isNotEmpty)
                      Image.file(File(hotel.imagePath), height: 120),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Cancel"),
                ),
                ElevatedButton(
                  onPressed: () async {
                    final newHotel = HotelModel(
                      id: hotel?.id,
                      name: nameController.text.trim(),
                      location: locationController.text.trim(),
                      description: descriptionController.text.trim(),
                      imagePath: selectedImage?.path ?? hotel?.imagePath ?? "",
                      phone: phoneController.text.trim(),
                      whatsapp: whatsappController.text.trim(),
                      priceRange: priceController.text.trim(),
                      category: "Hotel",
                    );

                    if (hotel == null) {
                      await service.addHotel(newHotel);
                    } else {
                      await service.updateHotel(newHotel);
                    }

                    Navigator.pop(context);
                    loadHotels();
                  },
                  child: const Text("Save"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  /// DELETE
  Future<void> deleteHotel(int id) async {
    await service.deleteHotel(id);
    loadHotels();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Manage Hotels")),

      floatingActionButton: FloatingActionButton(
        onPressed: () => openAddEditDialog(),
        child: const Icon(Icons.add),
      ),

      body: Column(
        children: [
          /// 🔍 SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: searchController,
              onChanged: filterHotels,
              decoration: InputDecoration(
                hintText: "Search hotels...",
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

                      return Card(
                        color: Colors.white10,
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: ListTile(
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: h.imagePath.isNotEmpty
                                ? Image.file(
                                    File(h.imagePath),
                                    width: 50,
                                    height: 50,
                                    fit: BoxFit.cover,
                                  )
                                : Container(
                                    width: 50,
                                    height: 50,
                                    color: Colors.grey[800],
                                    child: const Icon(Icons.hotel),
                                  ),
                          ),
                          title: Text(h.name),
                          subtitle: Text(h.location),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit),
                                onPressed: () => openAddEditDialog(hotel: h),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () => deleteHotel(h.id!),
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
