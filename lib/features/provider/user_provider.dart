import 'package:flutter/material.dart';
import 'package:movies_app/features/models/user_model.dart';

class UserProvider with ChangeNotifier {
  UserModel? currentUser;

  bool get isUserLoggedIn => currentUser != null;

  void updateUser(UserModel? user) {
    currentUser = user;
    notifyListeners();
  }

  void clearUser() {
    currentUser = null;
    notifyListeners();
  }
}
