// import 'dart:io';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:panorama_viewer/panorama_viewer.dart';

class VRViewScreen extends StatelessWidget {
  final String imagePath;

  const VRViewScreen({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("VR Experience")),
      body: PanoramaViewer(
        child: Image.file(File(imagePath), fit: BoxFit.cover),
      ),
    );
  }
}
