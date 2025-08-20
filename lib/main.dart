import 'package:flutter/material.dart';
import 'providers/auth_provider.dart';
import 'routes/app_routes.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthProvider(
      child: Builder(
        builder: (context) {
          return MaterialApp(
            title: 'Flutter Rotas Nomeadas',
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
              useMaterial3: true,
            ),
            initialRoute: LoginScreen.routeName,
            onGenerateRoute: (settings) => AppRoutes.onGenerateRoute(settings, context),
          );
        },
      ),
    );
  }
}
