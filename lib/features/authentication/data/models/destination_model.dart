class DestinationModel {
  final int? id;
  final String name;
  final String location;
  final String description;

  final String imagePath;
  final String vrImagePath;
  final String? videoPath;
  final String? audioGuidePath;

  DestinationModel({
    this.id,
    required this.name,
    required this.location,
    required this.description,
    required this.imagePath,
    required this.vrImagePath,
    this.videoPath,
    this.audioGuidePath,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": name,
      "location": location,
      "description": description,
      "imagePath": imagePath,
      "vrImagePath": vrImagePath,
      "videoPath": videoPath,
      "audioGuidePath": audioGuidePath,
    };
  }

  factory DestinationModel.fromMap(Map<String, dynamic> map) {
    return DestinationModel(
      id: map["id"],
      name: map["name"],
      location: map["location"],
      description: map["description"],
      imagePath: map["imagePath"],
      vrImagePath: map["vrImagePath"],
      videoPath: map["videoPath"],
      audioGuidePath: map["audioGuidePath"],
    );
  }
}
