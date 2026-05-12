//user_model.dart
class UserModel {
  final int? id;
  final String name;
  final String email;
  final String password;
  final String role;
  final String phone;

  UserModel({
    this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.role,
    required this.phone,
  });

  // Convert UserModel to Map for SQLite
  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": name,
      "email": email,
      "password": password,
      "role": role,
    };
  }

  // Create UserModel from Map (SQLite row)
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map["id"],
      name: map["name"],
      email: map["email"],
      password: map["password"],
      role: map["role"],
      phone: map["phone"] ?? '', // Handle null phone numbers
    );
  }

  // 🔹 copyWith method to update specific fields
  UserModel copyWith({
    int? id,
    String? name,
    String? email,
    String? password,
    String? role,
    String? phone,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      role: role ?? this.role,
      phone: phone ?? this.phone,
    );
  }
}
