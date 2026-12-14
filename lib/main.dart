import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:myproject1/auth/auth_wraper.dart';
import 'package:myproject1/auth/login_screen.dart';

import 'package:myproject1/auth/sign_up_scren.dart';
import 'package:myproject1/firebase_options.dart';
import 'package:myproject1/screens/edit_profile.dart';
import 'package:myproject1/screens/home_page.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
runApp(MyApp());

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home:   AuthWraper(),
    );
  }
}