class AgencyModel {
  final int? id;
  final String name;
  final String location;
  final String description;
  final String services;
  final String imagePath;
  final String phone;
  final String whatsapp;
  final String? website;

  AgencyModel({
    this.id,
    required this.name,
    required this.location,
    required this.description,
    required this.services,
    required this.imagePath,
    required this.phone,
    required this.whatsapp,
    this.website,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": name,
      "location": location,
      "description": description,
      "services": services,
      "imagePath": imagePath,
      "phone": phone,
      "whatsapp": whatsapp,
      "website": website,
    };
  }

  factory AgencyModel.fromMap(Map<String, dynamic> map) {
    return AgencyModel(
      id: map["id"],
      name: map["name"],
      location: map["location"],
      description: map["description"],
      services: map["services"],
      imagePath: map["imagePath"],
      phone: map["phone"],
      whatsapp: map["whatsapp"],
      website: map["website"],
    );
  }
}