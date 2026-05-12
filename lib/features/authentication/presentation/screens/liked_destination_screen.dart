import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tpa/core/services/destination_service.dart';
import 'package:tpa/core/services/like_service.dart';
import 'package:tpa/features/authentication/data/models/destination_model.dart';
import 'package:tpa/features/authentication/presentation/provider/auth_provider.dart';

class LikedDestinationsScreen extends StatefulWidget {
  const LikedDestinationsScreen({super.key});

  @override
  State<LikedDestinationsScreen> createState() =>
      _LikedDestinationsScreenState();
}

class _LikedDestinationsScreenState extends State<LikedDestinationsScreen> {
  final DestinationService service = DestinationService();

  List<DestinationModel> liked = [];

  @override
  void initState() {
    super.initState();
    loadLiked();
  }

  Future<void> loadLiked() async {
    final userId =
        Provider.of<AuthProvider>(context, listen: false).currentUser!.id!;

    final likedIds = await LikeService.getLikedIds(userId);

    final all = await service.getDestinations();

    setState(() {
      liked = all.where((d) => likedIds.contains(d.id)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Liked Destinations")),
      body: liked.isEmpty
          ? const Center(child: Text("No liked destinations yet"))
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.9,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: liked.length,
              itemBuilder: (context, index) {
                final d = liked[index];

                return Card(
                  child: Column(
                    children: [
                      Expanded(
                        child: Image.file(
                          File(d.imagePath),
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(d.name),
                      )
                    ],
                  ),
                );
              },
            ),
    );
  }
}