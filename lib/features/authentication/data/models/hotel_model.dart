class HotelModel {
  final int? id;
  final String name;
  final String location;
  final String description;
  final String imagePath;

  final String phone;
  final String whatsapp;
  final String priceRange;
  final String category; // Lodge / Hotel / Resort

  HotelModel({
    this.id,
    required this.name,
    required this.location,
    required this.description,
    required this.imagePath,
    required this.phone,
    required this.whatsapp,
    required this.priceRange,
    required this.category,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": name,
      "location": location,
      "description": description,
      "imagePath": imagePath,
      "phone": phone,
      "whatsapp": whatsapp,
      "priceRange": priceRange,
      "category": category,
    };
  }

  factory HotelModel.fromMap(Map<String, dynamic> map) {
    return HotelModel(
      id: map["id"],
      name: map["name"],
      location: map["location"],
      description: map["description"],
      imagePath: map["imagePath"],
      phone: map["phone"],
      whatsapp: map["whatsapp"],
      priceRange: map["priceRange"],
      category: map["category"],
    );
  }
}
