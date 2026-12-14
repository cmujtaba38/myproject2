import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:myproject1/auth/auth_service.dart';
import 'package:myproject1/auth/login_screen.dart';
import 'package:myproject1/screens/home_page.dart';

class AuthWraper extends StatelessWidget {
  const AuthWraper({super.key});

  @override
  Widget build(BuildContext context) {
    FirebaseAuth auth = FirebaseAuth.instance;
    return StreamBuilder(
      stream: auth.authStateChanges(),
    builder: (context, snapshot) {
      if (snapshot.hasData) {
        return HomePage();
      }else {
        return LoginScreen();
      }
    },);
  }
}
