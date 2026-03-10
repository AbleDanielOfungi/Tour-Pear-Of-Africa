import 'dart:io';
import 'package:flutter/material.dart';
import 'package:panorama/panorama.dart';

class VRViewScreen extends StatelessWidget {
  final String imagePath;

  const VRViewScreen({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("VR Experience")),

      body: Panorama(child: Image.file(File(imagePath))),
    );
  }
}
