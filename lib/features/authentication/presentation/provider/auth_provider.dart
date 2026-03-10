import 'package:flutter/material.dart';
import '../../../../core/services/auth_service.dart';
import '../../data/models/user_model.dart';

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

  // Future<bool> register(
  //   String name,
  //   String email,
  //   String password,
  //   String s,
  // ) async {
  //   final user = UserModel(
  //     name: name,
  //     email: email,
  //     password: password,
  //     role: '',
  //   );

  //   await _authService.register(user);

  //   return true;
  // }

  Future<bool> register(
    String name,
    String email,
    String password,
    String role, // receive role as parameter
  ) async {
    final user = UserModel(
      name: name.trim(),
      email: email.trim(),
      password: password,
      role: role.toLowerCase(), // ensure lowercase for consistency
    );

    await _authService.register(user);

    return true;
  }

  Future<void> updateCurrentUser() async {
    if (currentUser == null) return;

    await _authService.updateUser(currentUser!);

    notifyListeners();
  }
}
