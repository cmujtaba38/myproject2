import 'package:flutter/material.dart';

class EditProfile extends StatelessWidget {
  const EditProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold( 
      body:  Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
              const Text("Add Background Image"),
            ],
          ),
          Container( 
            height: 200,
            width: double.infinity,
            color: Colors.grey[300],
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column( 
                  children: [ 
                    CircleAvatar( 
                      radius: 50,
                      backgroundColor: Colors.grey[400],
                    ),
                    TextButton( 
                      onPressed: () {
                        // Add functionality to change profile picture
                      },
                      child: const Text("Change Profile Picture"),
                    ),
                  ],
                ),
              )
          ),

          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column( 
              children: [ 
                TextField( 
                  decoration: InputDecoration( 
                    labelText: "Name",
                    border: OutlineInputBorder( 
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                TextField( 
                  decoration: InputDecoration( 
                    labelText: "Email",
                    border: OutlineInputBorder( 
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                TextField( 
                  decoration: InputDecoration( 
                    labelText: "Bio",
                    border: OutlineInputBorder( 
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton( 
                  onPressed: () {
                    // Add functionality to save changes
                  },
                  child: const Text("Save Changes"),
                ),
              ],
            ),
          ),
          
      ],
      ),
    );
  }
}