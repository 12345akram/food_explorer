import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:food_explorer/core/widgets/custom_circule_progress_indicator.dart';
import 'package:food_explorer/features/auth/ui/views/login_view.dart';
import 'package:food_explorer/features/home/ui/home_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});
  static const String routeName = 'auth_gate';
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CustomCirculeProgressIndicator();
        }
        if (snapshot.hasData) {
          return HomeScreen();
        }
        return LoginView();
      },
    );
  }
}
