// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:video_player/video_player.dart';
// import 'package:audioplayers/audioplayers.dart';
// import '../../data/models/destination_model.dart';
// import 'vr_view_screen.dart';

// class DestinationDetailScreen extends StatefulWidget {
//   final DestinationModel destination;

//   const DestinationDetailScreen({super.key, required this.destination});

//   @override
//   State<DestinationDetailScreen> createState() =>
//       _DestinationDetailScreenState();
// }

// class _DestinationDetailScreenState extends State<DestinationDetailScreen> {
//   VideoPlayerController? _videoController;
//   final AudioPlayer _audioPlayer = AudioPlayer();

//   bool isVideoReady = false;
//   bool isPlayingAudio = false;

//   @override
//   void initState() {
//     super.initState();
//     initializeVideo();
//   }

//   void initializeVideo() async {
//     if (widget.destination.videoPath != null &&
//         widget.destination.videoPath!.isNotEmpty) {
//       _videoController = VideoPlayerController.file(
//         File(widget.destination.videoPath!),
//       );

//       await _videoController!.initialize();

//       setState(() {
//         isVideoReady = true;
//       });
//     }
//   }

//   void playAudio() async {
//     if (widget.destination.audioGuidePath != null) {
//       await _audioPlayer.play(
//         DeviceFileSource(widget.destination.audioGuidePath!),
//       );

//       setState(() {
//         isPlayingAudio = true;
//       });
//     }
//   }

//   void stopAudio() async {
//     await _audioPlayer.stop();

//     setState(() {
//       isPlayingAudio = false;
//     });
//   }

//   @override
//   void dispose() {
//     _videoController?.dispose();
//     _audioPlayer.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final destination = widget.destination;

//     return Scaffold(
//       appBar: AppBar(title: Text(destination.name)),

//       body: ListView(
//         padding: const EdgeInsets.all(20),
//         children: [
//           /// Preview Image
//           if (destination.imagePath.isNotEmpty)
//             ClipRRect(
//               borderRadius: BorderRadius.circular(12),
//               child: Image.file(
//                 File(destination.imagePath),
//                 height: 220,
//                 fit: BoxFit.cover,
//               ),
//             ),

//           const SizedBox(height: 20),

//           /// Location
//           Row(
//             children: [
//               const Icon(Icons.location_on),
//               const SizedBox(width: 6),
//               Text(
//                 destination.location,
//                 style: const TextStyle(fontSize: 16, color: Colors.grey),
//               ),
//             ],
//           ),

//           const SizedBox(height: 20),

//           /// Description
//           Text(destination.description, style: const TextStyle(fontSize: 16)),

//           const SizedBox(height: 30),

//           /// VR Experience
//           if (destination.vrImagePath.isNotEmpty)
//             ElevatedButton.icon(
//               icon: const Icon(Icons.vrpano),
//               label: const Text("Enter VR Experience"),
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) =>
//                         VRViewScreen(imagePath: destination.vrImagePath),
//                   ),
//                 );
//               },
//             ),

//           const SizedBox(height: 30),

//           /// Video Player
//           if (_videoController != null && isVideoReady)
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text(
//                   "Tour Video",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),

//                 const SizedBox(height: 10),

//                 AspectRatio(
//                   aspectRatio: _videoController!.value.aspectRatio,
//                   child: VideoPlayer(_videoController!),
//                 ),

//                 Row(
//                   children: [
//                     IconButton(
//                       icon: Icon(
//                         _videoController!.value.isPlaying
//                             ? Icons.pause
//                             : Icons.play_arrow,
//                       ),
//                       onPressed: () {
//                         setState(() {
//                           if (_videoController!.value.isPlaying) {
//                             _videoController!.pause();
//                           } else {
//                             _videoController!.play();
//                           }
//                         });
//                       },
//                     ),
//                   ],
//                 ),
//               ],
//             ),

//           const SizedBox(height: 30),

//           /// Audio Guide
//           if (destination.audioGuidePath != null)
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text(
//                   "Audio Tour Guide",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),

//                 const SizedBox(height: 10),

//                 Row(
//                   children: [
//                     ElevatedButton.icon(
//                       icon: const Icon(Icons.play_arrow),
//                       label: const Text("Play Guide"),
//                       onPressed: playAudio,
//                     ),

//                     const SizedBox(width: 10),

//                     ElevatedButton.icon(
//                       icon: const Icon(Icons.stop),
//                       label: const Text("Stop"),
//                       onPressed: stopAudio,
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//         ],
//       ),
//     );
//   }
// }


import 'dart:io';
import 'package:flutter/material.dart';
import 'package:tpa/features/authentication/presentation/screens/map_screen.dart';
import 'package:video_player/video_player.dart';
import 'package:audioplayers/audioplayers.dart';
import '../../data/models/destination_model.dart';
import 'vr_view_screen.dart';
import 'vr_video_screen.dart'; // 👈 NEW
import 'package:url_launcher/url_launcher.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class DestinationDetailScreen extends StatefulWidget {
  final DestinationModel destination;

  const DestinationDetailScreen({super.key, required this.destination});

  @override
  State<DestinationDetailScreen> createState() =>
      _DestinationDetailScreenState();
}

class _DestinationDetailScreenState extends State<DestinationDetailScreen> {
  VideoPlayerController? _videoController;
  final AudioPlayer _audioPlayer = AudioPlayer();

  bool isVideoReady = false;
  bool isPlayingAudio = false;

  @override
  void initState() {
    super.initState();
    initializeVideo();
  }

  void initializeVideo() async {
    if (widget.destination.videoPath != null &&
        widget.destination.videoPath!.isNotEmpty) {
      _videoController = VideoPlayerController.file(
        File(widget.destination.videoPath!),
      );

      await _videoController!.initialize();

      setState(() {
        isVideoReady = true;
      });
    }
  }

  void playAudio() async {
    if (widget.destination.audioGuidePath != null) {
      await _audioPlayer.play(
        DeviceFileSource(widget.destination.audioGuidePath!),
      );
      setState(() => isPlayingAudio = true);
    }
  }

  void stopAudio() async {
    await _audioPlayer.stop();
    setState(() => isPlayingAudio = false);
  }

  @override
  void dispose() {
    _videoController?.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final destination = widget.destination;

    return Scaffold(
      appBar: AppBar(title: Text(destination.name)),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          /// Preview Image
          if (destination.imagePath.isNotEmpty)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(
                File(destination.imagePath),
                height: 220,
                fit: BoxFit.cover,
              ),
            ),

          const SizedBox(height: 15),

          /// Category Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.grey.shade200,
            ),
            child: Text(
              destination.category,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),

          const SizedBox(height: 15),

          /// Location
          Row(
            children: [
              const Icon(Icons.location_on),
              const SizedBox(width: 6),
              Text(
                destination.location,
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ],
          ),

          const SizedBox(height: 20),

          /// Description
          Text(destination.description, style: const TextStyle(fontSize: 16)),

          const SizedBox(height: 30),
          const SizedBox(height: 20),

if (destination.latitude != null && destination.longitude != null)
  ElevatedButton.icon(
    icon: const Icon(Icons.map),
    label: const Text("View on Map"),
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => MapScreen(
            latitude: destination.latitude!,
            longitude: destination.longitude!,
            name: destination.name,
          ),
        ),
      );
    },
  ),


          /// VR IMAGE
          if (destination.vrImagePath.isNotEmpty)
            ElevatedButton.icon(
              icon: const Icon(Icons.vrpano),
              label: const Text("Enter VR Image Experience"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        VRViewScreen(imagePath: destination.vrImagePath),
                  ),
                );
              },
            ),

          const SizedBox(height: 15),

          /// VR VIDEO (NEW 🔥)
          if (destination.vrVideoPath != null &&
              destination.vrVideoPath!.isNotEmpty)
            ElevatedButton.icon(
              icon: const Icon(Icons.videocam),
              label: const Text("Enter VR Video Experience"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => VRVideoScreen(
                      videoPath: destination.vrVideoPath!,
                    ),
                  ),
                );
              },
            ),

          const SizedBox(height: 30),

          /// NORMAL VIDEO PLAYER
          if (_videoController != null && isVideoReady)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Tour Video",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 10),

                AspectRatio(
                  aspectRatio: _videoController!.value.aspectRatio,
                  child: VideoPlayer(_videoController!),
                ),

                Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        _videoController!.value.isPlaying
                            ? Icons.pause
                            : Icons.play_arrow,
                      ),
                      onPressed: () {
                        setState(() {
                          if (_videoController!.value.isPlaying) {
                            _videoController!.pause();
                          } else {
                            _videoController!.play();
                          }
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),

          const SizedBox(height: 30),

          /// AUDIO GUIDE
          if (destination.audioGuidePath != null)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Audio Tour Guide",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    ElevatedButton.icon(
                      icon: const Icon(Icons.play_arrow),
                      label: const Text("Play"),
                      onPressed: playAudio,
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.stop),
                      label: const Text("Stop"),
                      onPressed: stopAudio,
                    ),
                  ],
                ),
              ],
            ),

            //VIEW MAP
            if (destination.latitude != null && destination.longitude != null)
  Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SizedBox(height: 20),

      const Text(
        "Location on Map",
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),

      const SizedBox(height: 10),

      ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          height: 200,
          child: GoogleMap(
            initialCameraPosition: CameraPosition(
              target: LatLng(
                destination.latitude!,
                destination.longitude!,
              ),
              zoom: 14,
            ),
            markers: {
              Marker(
                markerId: const MarkerId("destination"),
                position: LatLng(
                  destination.latitude!,
                  destination.longitude!,
                ),
              ),
            },
            zoomControlsEnabled: false,
            liteModeEnabled: true, // 🔥 makes it smoother inside scroll
          ),
        ),
      ),

      const SizedBox(height: 10),

      /// Navigate Button
      ElevatedButton.icon(
        icon: const Icon(Icons.navigation),
        label: const Text("Navigate"),
        onPressed: () {
          final lat = destination.latitude!;
          final lng = destination.longitude!;
          final url = "https://www.google.com/maps/search/?api=1&query=$lat,$lng";

          // Use url_launcher
          launchUrl(Uri.parse(url));
        },
      ),
    ],
  ),



        ],
      ),
    );
  }
}