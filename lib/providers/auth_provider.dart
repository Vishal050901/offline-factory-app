import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  bool isLoggedIn = false;
  String role = '';
  String email = '';

  void login(String userEmail, String userRole) {
    email = userEmail;
    role = userRole;
    isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    isLoggedIn = false;
    role = '';
    email = '';
    notifyListeners();
  }
}
