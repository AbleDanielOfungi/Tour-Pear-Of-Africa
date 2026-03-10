import 'package:flutter/material.dart';
import 'package:tpa/features/authentication/data/models/user_model.dart';
import '../../../core/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  UserModel? currentUser;

  Future<bool> login(String email, String password) async {
    final user = await _authService.login(email, password);

    if (user != null) {
      currentUser = user;
      notifyListeners();
      return true;
    }

    return false;
  }

  Future<void> register(String name, String email, String password) async {
    final user = UserModel(
      name: name,
      email: email,
      password: password,
      role: "tourist",
    );

    await _authService.register(user);
  }
}
