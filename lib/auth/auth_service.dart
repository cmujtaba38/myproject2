import 'package:firebase_auth/firebase_auth.dart';
//import 'package:firebase_core/firebase_core.dart';

class AuthService {

  FirebaseAuth auth = FirebaseAuth.instance;



  Future<void> signUp(String email, String password) async {
    try {
      await auth.createUserWithEmailAndPassword(email: email, password: password);
    } catch (e) {
      print('Error signing up: $e');
    }
  }


  Future<void> login({required String email, required String password}) async {

    await auth.signInWithEmailAndPassword(email: email, password: password);


  }

  Future<void> resetPassword(String email) async {
    
      await auth.sendPasswordResetEmail(email: email);
   
  }
}

