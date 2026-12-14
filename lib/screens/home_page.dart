import 'package:flutter/material.dart';
import 'package:myproject1/auth/login_screen.dart';
import 'package:myproject1/screens/edit_profile.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold( 
      appBar: AppBar( 
        leading: IconButton( 
          icon: const Icon(Icons.edit),
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => EditProfile()));
          },
        ),

        actions: [ 
         CircleAvatar( 
            
          ),
          IconButton( 
            icon: const Icon(Icons.person),
            onPressed: () {
              
            },
          ),
          IconButton( 
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushAndRemoveUntil(context,
               MaterialPageRoute(builder: (context) => LoginScreen()), (route) => false);
            },
          ),
        ],
      ),
    );
  }
}