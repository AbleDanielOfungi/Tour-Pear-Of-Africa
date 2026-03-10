import 'dart:io';
import 'package:flutter/material.dart';
import 'package:tpa/core/services/destination_service.dart';
import 'package:tpa/core/utils/media_picker.dart';
import '../../data/models/destination_model.dart';

class AddDestinationScreen extends StatefulWidget {
  const AddDestinationScreen({super.key});

  @override
  State<AddDestinationScreen> createState() => _AddDestinationScreenState();
}

class _AddDestinationScreenState extends State<AddDestinationScreen> {
  final nameController = TextEditingController();
  final locationController = TextEditingController();
  final descriptionController = TextEditingController();

  final DestinationService destinationService = DestinationService();

  File? previewImage;
  File? vrImage;
  File? videoFile;
  File? audioFile;

  bool isSaving = false;

  Future<void> saveDestination() async {
    if (nameController.text.isEmpty || locationController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill required fields")),
      );
      return;
    }

    setState(() {
      isSaving = true;
    });

    final destination = DestinationModel(
      name: nameController.text.trim(),
      location: locationController.text.trim(),
      description: descriptionController.text.trim(),
      imagePath: previewImage?.path ?? "",
      vrImagePath: vrImage?.path ?? "",
      videoPath: videoFile?.path,
      audioGuidePath: audioFile?.path,
    );

    await destinationService.addDestination(destination);

    setState(() {
      isSaving = false;
    });

    Navigator.pop(context);
  }

  Widget buildMediaPreview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (previewImage != null)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Preview Image Selected"),
              const SizedBox(height: 8),
              Image.file(previewImage!, height: 120),
              const SizedBox(height: 20),
            ],
          ),

        if (vrImage != null)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("360° Image Selected"),
              const SizedBox(height: 8),
              Image.file(vrImage!, height: 120),
              const SizedBox(height: 20),
            ],
          ),

        if (videoFile != null)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Video Selected"),
              const SizedBox(height: 8),
              Text(videoFile!.path.split('/').last),
              const SizedBox(height: 20),
            ],
          ),

        if (audioFile != null)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Audio Guide Selected"),
              const SizedBox(height: 8),
              Text(audioFile!.path.split('/').last),
              const SizedBox(height: 20),
            ],
          ),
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
            /// Destination Name
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Destination Name"),
            ),

            const SizedBox(height: 16),

            /// Location
            TextField(
              controller: locationController,
              decoration: const InputDecoration(labelText: "Location"),
            ),

            const SizedBox(height: 16),

            /// Description
            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(labelText: "Description"),
              maxLines: 4,
            ),

            const SizedBox(height: 30),

            /// Upload Preview Image
            ElevatedButton.icon(
              icon: const Icon(Icons.image),
              label: const Text("Upload Preview Image"),
              onPressed: () async {
                previewImage = await MediaPicker.pickImage();
                setState(() {});
              },
            ),

            const SizedBox(height: 10),

            /// Upload VR Image
            ElevatedButton.icon(
              icon: const Icon(Icons.panorama),
              label: const Text("Upload 360° VR Image"),
              onPressed: () async {
                vrImage = await MediaPicker.pickImage();
                setState(() {});
              },
            ),

            const SizedBox(height: 10),

            /// Upload Video
            ElevatedButton.icon(
              icon: const Icon(Icons.video_library),
              label: const Text("Upload Tour Video"),
              onPressed: () async {
                videoFile = await MediaPicker.pickVideo();
                setState(() {});
              },
            ),

            const SizedBox(height: 10),

            /// Upload Audio
            ElevatedButton.icon(
              icon: const Icon(Icons.audiotrack),
              label: const Text("Upload Audio Guide"),
              onPressed: () async {
                audioFile = await MediaPicker.pickAudio();
                setState(() {});
              },
            ),

            const SizedBox(height: 30),

            /// Media Preview
            buildMediaPreview(),

            const SizedBox(height: 20),

            /// Save Button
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
