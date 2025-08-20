import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class AuthProvider extends InheritedNotifier<AuthService> {
  AuthProvider({super.key, required super.child})
      : super(
          notifier: AuthService(),
        );

  static AuthService of(BuildContext context) {
    final AuthProvider? provider =
        context.dependOnInheritedWidgetOfExactType<AuthProvider>();
    if (provider == null) {
      throw Exception('AuthProvider não encontrado no contexto');
    }
    return provider.notifier!;
  }
}