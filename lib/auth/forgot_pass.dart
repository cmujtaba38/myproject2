import 'package:flutter/material.dart';
import 'package:myproject1/auth/auth_service.dart';

class ForgotPass extends StatelessWidget {
   ForgotPass({super.key});

  final emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();


  AuthService authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold( 
      
      body: Stack( 
        children: [ 
          Container( 
            height: MediaQuery.of(context).size.height * 0.3,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xFF31B8B9),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 200, top: 50.0),
              child: Text("Forgot Password", style: TextStyle(fontSize: 30, color: Colors.white),),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.7,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Color(0xffecf0f3),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Column( 
                    children: [ 
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text("Enter your email address to reset your password", style: TextStyle(fontSize: 20),),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Form(
                key: formKey,
                child: TextFormField(
                  controller: emailController,
                  decoration: InputDecoration(
                    labelText: "Email",
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                // Add your password reset logic here
                authService.resetPassword(emailController.text).then((value) {
                  emailController.clear();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Password reset email sent")),
                  );
                },);
              },
              child: Text("Reset Password"),
            ),
                    ],
                  ),
              
            ),
          ),
        ],
      )
    );
  }
}