import 'package:flutter/material.dart';

import '../services/api.dart';

class AuthProvider extends ChangeNotifier {
  String? _token;
  String? get token => _token;
  bool get isLoggedIn => _token != null;

  bool loading = false;
  String? error;

  Future<bool> login(String username, String password) async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      _token = await Api.login(username, password);
      loading = false;
      notifyListeners();
      return true;
    } catch (e) {
      error =
          "Connexion impossible. Vérifie les identifiants et que le serveur tourne (http://localhost:8000).";
      loading = false;
      notifyListeners();
      return false;
    }
  }

  void logout() {
    _token = null;
    notifyListeners();
  }
}
