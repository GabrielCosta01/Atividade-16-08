import 'package:flutter/material.dart';

class AuthService extends ChangeNotifier {
  bool _isAuthenticated = false;
  Map<String, dynamic> _userData = {};

  bool get isAuthenticated => _isAuthenticated;
  Map<String, dynamic> get userData => _userData;

  Future<bool> login(String username, String password) async {
    if (username == 'usuario' && password == 'senha123') {
      _isAuthenticated = true;
      _userData = {
        'nome': 'Usuário Teste',
        'dataNascimento': '01/01/1990',
        'telefone': '(64) 99999-9999',
      };
      notifyListeners();
      return true;
    }
    return false;
  }

  // Método para fazer logout
  void logout() {
    _isAuthenticated = false;
    _userData = {};
    notifyListeners();
  }
}
