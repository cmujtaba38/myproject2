import 'package:flutter/material.dart';

class Mycustomfields extends StatelessWidget {
  const Mycustomfields({
    required this.hinttext,
    required this.prefixicon,
    required this.controller,
    this.validator,
    this.obscuretext = false,
    this.suffixicon,
    super.key 
    });
    final String hinttext;
    final IconData prefixicon;
    final IconData? suffixicon;
    final TextEditingController controller;
    final String? Function(String?)? validator;
    final bool obscuretext;

  @override
  Widget build(BuildContext context) {
    return TextFormField( 
      controller: controller,
      validator: validator,
      obscureText: obscuretext,
      decoration: InputDecoration( 
        hintText: hinttext,
        prefixIcon: Icon(prefixicon),
        suffixIcon: suffixicon != null ? Icon(suffixicon) : null,
        border: OutlineInputBorder( 
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}