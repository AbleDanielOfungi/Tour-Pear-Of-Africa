// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:tpa/core/services/destination_service.dart';
// import 'package:tpa/core/utils/media_picker.dart';
// import '../../data/models/destination_model.dart';

// class AddDestinationScreen extends StatefulWidget {
//   const AddDestinationScreen({super.key});

//   @override
//   State<AddDestinationScreen> createState() => _AddDestinationScreenState();
// }

// class _AddDestinationScreenState extends State<AddDestinationScreen> {
//   final nameController = TextEditingController();
//   final locationController = TextEditingController();
//   final descriptionController = TextEditingController();

//   final DestinationService destinationService = DestinationService();

//   File? previewImage;
//   File? vrImage;

//   // NEW: VR VIDEO (important upgrade)
//   File? vrVideo;
//   File? videoFile; // keep original video for preview

//   File? audioFile;

//   bool isSaving = false;

//   // NEW: Category system (prevents duplicates)
//   String? selectedCategory;

//   final List<String> categories = [
//     "Game Park",
//     "Nature Site",
//     "Cultural Site",
//     "Lake",
//     "Mountain",
//     "Historical Site",
//     "Other",
//   ];

//   Future<void> saveDestination() async {
//     if (nameController.text.isEmpty || locationController.text.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Please fill required fields")),
//       );
//       return;
//     }

//     setState(() => isSaving = true);

//     final destination = DestinationModel(
//       name: nameController.text.trim(),
//       location: locationController.text.trim(),
//       description: descriptionController.text.trim(),
//       category: selectedCategory ?? "Other",

//       imagePath: previewImage?.path ?? "",
//       vrImagePath: vrImage?.path ?? "",
//       videoPath: videoFile?.path,

//       // NEW VR VIDEO FIELD
//       vrVideoPath: vrVideo?.path,

//       audioGuidePath: audioFile?.path,
//     );

//     await destinationService.addDestination(destination);

//     setState(() => isSaving = false);

//     Navigator.pop(context);
//   }

//   Widget buildMediaPreview() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         if (previewImage != null) ...[
//           const Text("Preview Image"),
//           const SizedBox(height: 8),
//           Image.file(previewImage!, height: 120),
//           const SizedBox(height: 20),
//         ],

//         if (vrImage != null) ...[
//           const Text("360° VR Image"),
//           const SizedBox(height: 8),
//           Image.file(vrImage!, height: 120),
//           const SizedBox(height: 20),
//         ],

//         if (vrVideo != null) ...[
//           const Text("VR Video Selected"),
//           const SizedBox(height: 8),
//           Text(vrVideo!.path.split('/').last),
//           const SizedBox(height: 20),
//         ],

//         if (videoFile != null) ...[
//           const Text("Original Video Selected"),
//           const SizedBox(height: 8),
//           Text(videoFile!.path.split('/').last),
//           const SizedBox(height: 20),
//         ],

//         if (audioFile != null) ...[
//           const Text("Audio Guide"),
//           const SizedBox(height: 8),
//           Text(audioFile!.path.split('/').last),
//           const SizedBox(height: 20),
//         ],

//         if (audioFile != null) ...[
//           const Text("Audio Guide"),
//           const SizedBox(height: 8),
//           Text(audioFile!.path.split('/').last),
//           const SizedBox(height: 20),
//         ],
//       ],
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Add Destination")),

//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: ListView(
//           children: [
//             TextField(
//               controller: nameController,
//               decoration: const InputDecoration(labelText: "Destination Name"),
//             ),

//             const SizedBox(height: 16),

//             TextField(
//               controller: locationController,
//               decoration: const InputDecoration(labelText: "Location"),
//             ),

//             const SizedBox(height: 16),

//             TextField(
//               controller: descriptionController,
//               decoration: const InputDecoration(labelText: "Description"),
//               maxLines: 4,
//             ),

//             const SizedBox(height: 16),

//             // CATEGORY DROPDOWN (IMPORTANT)
//             DropdownButtonFormField<String>(
//               value: selectedCategory,
//               decoration: const InputDecoration(labelText: "Category"),
//               items: categories.map((cat) {
//                 return DropdownMenuItem(value: cat, child: Text(cat));
//               }).toList(),
//               onChanged: (value) {
//                 setState(() => selectedCategory = value);
//               },
//             ),

//             const SizedBox(height: 25),

//             /// IMAGE UPLOADS
//             ElevatedButton.icon(
//               icon: const Icon(Icons.image),
//               label: const Text("Upload Preview Image"),
//               onPressed: () async {
//                 previewImage = await MediaPicker.pickImage();
//                 setState(() {});
//               },
//             ),
//             const SizedBox(height: 10),
//             ElevatedButton.icon(
//               icon: const Icon(Icons.panorama),
//               label: const Text("Upload 360° VR Image"),
//               onPressed: () async {
//                 vrImage = await MediaPicker.pickImage();
//                 setState(() {});
//               },
//             ),

//             const SizedBox(height: 10),

//               ElevatedButton.icon(
//               icon: const Icon(Icons.videocam),
//               label: const Text("Upload Video"),
//               onPressed: () async {
//                 videoFile = await MediaPicker.pickVideo();
//                 setState(() {});
//               },
//             ),

//             const SizedBox(height: 10),

//             /// VR VIDEO UPLOAD (NEW)
//             ElevatedButton.icon(
//               icon: const Icon(Icons.videocam),
//               label: const Text("Upload VR Video"),
//               onPressed: () async {
//                 vrVideo = await MediaPicker.pickVideo();
//                 setState(() {});
//               },
//             ),

//             const SizedBox(height: 10),

//             ElevatedButton.icon(
//               icon: const Icon(Icons.audiotrack),
//               label: const Text("Upload Audio Guide"),
//               onPressed: () async {
//                 audioFile = await MediaPicker.pickAudio();
//                 setState(() {});
//               },
//             ),

//             const SizedBox(height: 30),

//             buildMediaPreview(),

//             const SizedBox(height: 20),

//             ElevatedButton(
//               onPressed: isSaving ? null : saveDestination,
//               child: isSaving
//                   ? const CircularProgressIndicator()
//                   : const Text("Save Destination"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'dart:io';
import 'package:flutter/material.dart';
import 'package:tpa/core/services/destination_service.dart';
import 'package:tpa/core/utils/media_picker.dart';
import 'package:tpa/features/authentication/presentation/screens/map_picker.dart';
import '../../data/models/destination_model.dart';


class AddDestinationScreen extends StatefulWidget {
  const AddDestinationScreen({super.key});

  @override
  State<AddDestinationScreen> createState() =>
      _AddDestinationScreenState();
}

class _AddDestinationScreenState extends State<AddDestinationScreen> {
  final nameController = TextEditingController();
  final locationController = TextEditingController();
  final descriptionController = TextEditingController();

  final DestinationService destinationService = DestinationService();

  File? previewImage;
  File? vrImage;
  File? vrVideo;
  File? videoFile;
  File? audioFile;

  bool isSaving = false;

  String? selectedCategory;

  final List<String> categories = [
    "Game Park",
    "Nature Site",
    "Cultural Site",
    "Lake",
    "Mountain",
    "Historical Site",
    "Other",
  ];

  // 🌍 MAP COORDINATES
  double? selectedLat;
  double? selectedLng;

  Future<void> saveDestination() async {
    if (nameController.text.isEmpty || locationController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill required fields")),
      );
      return;
    }

    setState(() => isSaving = true);

    final destination = DestinationModel(
      name: nameController.text.trim(),
      location: locationController.text.trim(),
      description: descriptionController.text.trim(),
      category: selectedCategory ?? "Other",
      imagePath: previewImage?.path ?? "",
      vrImagePath: vrImage?.path ?? "",
      videoPath: videoFile?.path,
      vrVideoPath: vrVideo?.path,
      audioGuidePath: audioFile?.path,
      latitude: selectedLat,
      longitude: selectedLng,
    );

    await destinationService.addDestination(destination);

    setState(() => isSaving = false);

    Navigator.pop(context);
  }

  Widget buildMediaPreview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (previewImage != null) ...[
          const Text("Preview Image"),
          const SizedBox(height: 8),
          Image.file(previewImage!, height: 120),
          const SizedBox(height: 20),
        ],

        if (vrImage != null) ...[
          const Text("360° VR Image"),
          const SizedBox(height: 8),
          Image.file(vrImage!, height: 120),
          const SizedBox(height: 20),
        ],

        if (vrVideo != null) ...[
          const Text("VR Video Selected"),
          const SizedBox(height: 8),
          Text(vrVideo!.path.split('/').last),
          const SizedBox(height: 20),
        ],

        if (videoFile != null) ...[
          const Text("Tour Video Selected"),
          const SizedBox(height: 8),
          Text(videoFile!.path.split('/').last),
          const SizedBox(height: 20),
        ],

        if (audioFile != null) ...[
          const Text("Audio Guide"),
          const SizedBox(height: 8),
          Text(audioFile!.path.split('/').last),
          const SizedBox(height: 20),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Destination")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            /// NAME
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Destination Name"),
            ),

            const SizedBox(height: 16),

            /// LOCATION TEXT
            TextField(
              controller: locationController,
              decoration: const InputDecoration(labelText: "Location"),
            ),

            const SizedBox(height: 16),

            /// DESCRIPTION
            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(labelText: "Description"),
              maxLines: 4,
            ),

            const SizedBox(height: 16),

            /// CATEGORY
            DropdownButtonFormField<String>(
              value: selectedCategory,
              decoration: const InputDecoration(labelText: "Category"),
              items: categories.map((cat) {
                return DropdownMenuItem(value: cat, child: Text(cat));
              }).toList(),
              onChanged: (value) {
                setState(() => selectedCategory = value);
              },
            ),

            const SizedBox(height: 20),

            /// 🌍 MAP PICKER
            ElevatedButton.icon(
              icon: const Icon(Icons.map),
              label: const Text("Pick Location on Map"),
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const MapPickerScreen()),
                );

                if (result != null) {
                  setState(() {
                    selectedLat = result['lat'];
                    selectedLng = result['lng'];
                  });
                }
              },
            ),

            /// SHOW SELECTED LOCATION
            if (selectedLat != null && selectedLng != null) ...[
              const SizedBox(height: 10),
              Text(
                "Selected Location:\nLat: $selectedLat\nLng: $selectedLng",
                style: const TextStyle(color: Colors.grey),
              ),
            ],

            const SizedBox(height: 25),

            /// MEDIA UPLOADS
            ElevatedButton.icon(
              icon: const Icon(Icons.image),
              label: const Text("Upload Preview Image"),
              onPressed: () async {
                previewImage = await MediaPicker.pickImage();
                setState(() {});
              },
            ),

            const SizedBox(height: 10),

            ElevatedButton.icon(
              icon: const Icon(Icons.panorama),
              label: const Text("Upload 360° VR Image"),
              onPressed: () async {
                vrImage = await MediaPicker.pickImage();
                setState(() {});
              },
            ),

            const SizedBox(height: 10),

            ElevatedButton.icon(
              icon: const Icon(Icons.videocam),
              label: const Text("Upload Tour Video"),
              onPressed: () async {
                videoFile = await MediaPicker.pickVideo();
                setState(() {});
              },
            ),

            const SizedBox(height: 10),

            ElevatedButton.icon(
              icon: const Icon(Icons.vrpano),
              label: const Text("Upload VR Video"),
              onPressed: () async {
                vrVideo = await MediaPicker.pickVideo();
                setState(() {});
              },
            ),

            const SizedBox(height: 10),

            ElevatedButton.icon(
              icon: const Icon(Icons.audiotrack),
              label: const Text("Upload Audio Guide"),
              onPressed: () async {
                audioFile = await MediaPicker.pickAudio();
                setState(() {});
              },
            ),

            const SizedBox(height: 30),

            /// MEDIA PREVIEW
            buildMediaPreview(),

            const SizedBox(height: 20),

            /// SAVE BUTTON
            ElevatedButton(
              onPressed: isSaving ? null : saveDestination,
              child: isSaving
                  ? const CircularProgressIndicator()
                  : const Text("Save Destination"),
            ),
          ],
        ),
      ),
    );
  }
}