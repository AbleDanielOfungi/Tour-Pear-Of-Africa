// class DestinationModel {
//   final int? id;
//   final String name;
//   final String location;
//   final String description;
//   final String category; // NEW

//   final String imagePath;
//   final String vrImagePath;
//   final String? videoPath;
//   final String? vrVideoPath; // NEW (nullable)
//   final String? audioGuidePath;

//   DestinationModel({
//     this.id,
//     required this.name,
//     required this.location,
//     required this.description,
//     required this.imagePath,
//     required this.vrImagePath,
//     this.videoPath,
//     this.audioGuidePath,
//   });

//   Map<String, dynamic> toMap() {
//     return {
//       "id": id,
//       "name": name,
//       "location": location,
//       "description": description,
//       "imagePath": imagePath,
//       "vrImagePath": vrImagePath,
//       "videoPath": videoPath,
//       "audioGuidePath": audioGuidePath,
//     };
//   }

//   factory DestinationModel.fromMap(Map<String, dynamic> map) {
//     return DestinationModel(
//       id: map["id"],
//       name: map["name"],
//       location: map["location"],
//       description: map["description"],
//       imagePath: map["imagePath"],
//       vrImagePath: map["vrImagePath"],
//       videoPath: map["videoPath"],
//       audioGuidePath: map["audioGuidePath"],
//     );
//   }
// }


// class DestinationModel {
//   final int? id;
//   final String name;
//   final String location;
//   final String description;

//   final String category; // ✅ NEW

//   final String imagePath;
//   final String vrImagePath;

//   final String? videoPath;
//   final String? vrVideoPath; // ✅ NEW
//   final String? audioGuidePath;
//   //new
  

//   DestinationModel({
//     this.id,
//     required this.name,
//     required this.location,
//     required this.description,

//     required this.category, // ✅ ADD THIS

//     required this.imagePath,
//     required this.vrImagePath,

//     this.videoPath,
//     this.vrVideoPath, // ✅ ADD THIS
//     this.audioGuidePath,
//   });

//   Map<String, dynamic> toMap() {
//     return {
//       "id": id,
//       "name": name,
//       "location": location,
//       "description": description,

//       "category": category, // ✅ ADD THIS

//       "imagePath": imagePath,
//       "vrImagePath": vrImagePath,

//       "videoPath": videoPath,
//       "vrVideoPath": vrVideoPath, // ✅ ADD THIS

//       "audioGuidePath": audioGuidePath,
//     };
//   }

//   factory DestinationModel.fromMap(Map<String, dynamic> map) {
//     return DestinationModel(
//       id: map["id"],
//       name: map["name"],
//       location: map["location"],
//       description: map["description"],

//       category: map["category"] ?? "Other", // ✅ ADD THIS

//       imagePath: map["imagePath"],
//       vrImagePath: map["vrImagePath"],

//       videoPath: map["videoPath"],
//       vrVideoPath: map["vrVideoPath"], // ✅ ADD THIS

//       audioGuidePath: map["audioGuidePath"],
//     );
//   }
// }



class DestinationModel {
  final int? id;
  final String name;
  final String location;
  final String description;

  final String category;

  final String imagePath;
  final String vrImagePath;

  final String? videoPath;
  final String? vrVideoPath;
  final String? audioGuidePath;

  // 🌍 NEW (Maps)
  final double? latitude;
  final double? longitude;

  DestinationModel({
    this.id,
    required this.name,
    required this.location,
    required this.description,
    required this.category,
    required this.imagePath,
    required this.vrImagePath,
    this.videoPath,
    this.vrVideoPath,
    this.audioGuidePath,
    this.latitude,
    this.longitude,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": name,
      "location": location,
      "description": description,
      "category": category,
      "imagePath": imagePath,
      "vrImagePath": vrImagePath,
      "videoPath": videoPath,
      "vrVideoPath": vrVideoPath,
      "audioGuidePath": audioGuidePath,

      // 🌍 NEW
      "latitude": latitude,
      "longitude": longitude,
    };
  }

  factory DestinationModel.fromMap(Map<String, dynamic> map) {
    return DestinationModel(
      id: map["id"],
      name: map["name"] ?? "",
      location: map["location"] ?? "",
      description: map["description"] ?? "",
      category: map["category"] ?? "Other",
      imagePath: map["imagePath"] ?? "",
      vrImagePath: map["vrImagePath"] ?? "",
      videoPath: map["videoPath"],
      vrVideoPath: map["vrVideoPath"],
      audioGuidePath: map["audioGuidePath"],

      // 🌍 NEW (safe parsing)
      latitude: map["latitude"] != null
          ? double.tryParse(map["latitude"].toString())
          : null,
      longitude: map["longitude"] != null
          ? double.tryParse(map["longitude"].toString())
          : null,
    );
  }

  // 🔁 VERY IMPORTANT (for updates)
  DestinationModel copyWith({
    int? id,
    String? name,
    String? location,
    String? description,
    String? category,
    String? imagePath,
    String? vrImagePath,
    String? videoPath,
    String? vrVideoPath,
    String? audioGuidePath,
    double? latitude,
    double? longitude,
  }) {
    return DestinationModel(
      id: id ?? this.id,
      name: name ?? this.name,
      location: location ?? this.location,
      description: description ?? this.description,
      category: category ?? this.category,
      imagePath: imagePath ?? this.imagePath,
      vrImagePath: vrImagePath ?? this.vrImagePath,
      videoPath: videoPath ?? this.videoPath,
      vrVideoPath: vrVideoPath ?? this.vrVideoPath,
      audioGuidePath: audioGuidePath ?? this.audioGuidePath,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }
}