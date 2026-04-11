import 'dart:io';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VRVideoScreen extends StatefulWidget {
  final String videoPath;

  const VRVideoScreen({super.key, required this.videoPath});

  @override
  State<VRVideoScreen> createState() => _VRVideoScreenState();
}

class _VRVideoScreenState extends State<VRVideoScreen> {
  late VideoPlayerController _controller;

  double dragX = 0; // simulate VR movement

  @override
  void initState() {
    super.initState();

    _controller = VideoPlayerController.file(File(widget.videoPath))
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
        _controller.setLooping(true);
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void handleDrag(DragUpdateDetails details) {
    setState(() {
      dragX += details.delta.dx * 0.5; // simulate camera rotation
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("VR Video Experience")),

      body: _controller.value.isInitialized
          ? GestureDetector(
              onPanUpdate: handleDrag,
              child: Center(
                child: Transform(
                  transform: Matrix4.identity()..rotateY(dragX * 0.01),
                  alignment: Alignment.center,
                  child: AspectRatio(
                    
                    aspectRatio: _controller.value.aspectRatio,
                    child: VideoPlayer(_controller),
                  ),
                ),
              ),
            )
          : const Center(child: CircularProgressIndicator()),
    );
  }
}
