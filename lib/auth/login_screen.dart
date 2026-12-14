import 'package:flutter/material.dart';
import 'package:myproject1/auth/auth_service.dart';
import 'package:myproject1/auth/forgot_pass.dart';
import 'package:myproject1/auth/mycustomfields.dart';
import 'package:myproject1/auth/sign_up_scren.dart';
import 'package:myproject1/screens/home_page.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  AuthService authService = AuthService();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold( 
      body: Stack( 
        children: [ 
          Container( 
            height: height * 0.3,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xFF31B8B9),
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 200, top: 50.0),
            child: Text("Login", style: TextStyle(fontSize: 30, color: Colors.white),),
          ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: height * 0.7,
              width: width,
              decoration: const BoxDecoration(
                color: Color(0xffecf0f3),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column( 
                children: [ 
                  Row( 
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [ 
                      Text("Login Account", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),),
                    ],
                  ),
                  SizedBox(height: 30,),
                  Form(
                    key: formKey,
                    child: Mycustomfields(
                      controller: emailController,
                      hinttext: "Email",
                      prefixicon: Icons.email,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        return null;
                      },
                      
                    ),
                  ),
                  SizedBox(height: 30,),
                  Mycustomfields(
                    controller: passwordController,
                    hinttext: "Password",
                    prefixicon: Icons.lock,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }
                      return null;
                    },
                     
                  ),
                  SizedBox(height: 15,),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(builder: (context) => ForgotPass()));
                        },
                        child: Text("Forgot Password?"),
                      ),
                    ],
                  ),
                  SizedBox(height: 30,),
                  Row(
                    children: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(builder: (context) => SignUpScren()));
                        },
                        child: Text("Don't have an account? Sign Up"),
                      ),
                    ],
                  ),
                  SizedBox(height: 20,),



                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF137a79),
                      padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        // Perform login logic here
                        
                      }
                      authService.login(
                        email: emailController.text,
                         password: passwordController.text).then((value) {
                           emailController.clear();
                           passwordController.clear();
                           ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Login Successful"),),
                           );
                         },);
                         Navigator.push(
                          context, MaterialPageRoute(builder: (context) => HomePage()));
                    },
                    child: Text("Login",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            ),
          ),
        ],
      ),
    );
  }
}