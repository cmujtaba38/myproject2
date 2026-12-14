import 'package:flutter/material.dart';
import 'package:myproject1/auth/auth_service.dart';
import 'package:myproject1/auth/login_screen.dart';
import 'package:myproject1/auth/mycustomfields.dart';

class SignUpScren extends StatefulWidget {
  const SignUpScren({super.key});

  @override
  State<SignUpScren> createState() => _SignUpScrenState();
}

class _SignUpScrenState extends State<SignUpScren> {

  AuthService authService = AuthService();
  final  nameController = TextEditingController();
  final  emailController = TextEditingController();
  final  passwordController = TextEditingController();
   final formKey = GlobalKey<FormState>();
   bool isChecked = false;

  @override
  Widget build(BuildContext context) {
     final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold( 
      body: Stack( 
        children: [ 
          Container( 
            height: height * 0.2,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xFF31B8B9),
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 200, top: 50.0),
            child: Text("Sign Up", style: TextStyle(fontSize: 30, color: Colors.white),),
          ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: height * 0.8,
              width: width,
              decoration: const BoxDecoration(
                color: Color(0xffecf0f3),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
                
            ),

            child: Padding(
              padding: const EdgeInsets.only(top: 20.0, left: 20.0, right: 20.0),
              child: Column( 
                children: [ 
                  Row( 
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [ 
                      Text("Create Account", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),),
                    ],
                  ),
                  SizedBox(height: 30,),
                  Form(
                    key: formKey,
                    child: Mycustomfields(
                      hinttext: "Enter your name",
                      prefixicon: Icons.person,
                      controller: nameController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your name";
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(height: 30,),
                  Mycustomfields(
                    hinttext: "Enter your email",
                    prefixicon: Icons.email,
                    controller: emailController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter your email";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 30,),
                  Mycustomfields(
                    hinttext: "Enter your password",
                    prefixicon: Icons.lock,
                    controller: passwordController,
                    suffixicon: Icons.visibility_off,
                    obscuretext: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter your password";
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: 20,),
                 Row( 
                  children: [ 
                    Checkbox(onChanged:  (value) {
                      setState(() {
                        isChecked = !isChecked;
                      });
                    }, value: isChecked),

                     TextButton(
                    onPressed: () {
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => LoginScreen()));
                      
                    },
                    child: Text("Already have an account? Login"),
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
                    
                        authService.signUp(emailController.text, passwordController.text);

                        // Perform sign-up logic here
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Signing up...')),
                        );
                      if (formKey.currentState!.validate()) {
                        
                      }
                    },
                    child: Text("Sign Up",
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