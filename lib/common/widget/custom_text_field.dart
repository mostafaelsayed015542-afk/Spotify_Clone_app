import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String? hintText;
  final bool? isPassword;
  final TextEditingController? controller;
  final bool darkmode;
  const CustomTextField({
    super.key,
    required this.hintText,
    required this.isPassword,
    this.controller,
    required this.darkmode,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(vertical: 25, horizontal: 15),

        hintText: hintText,
        hintStyle: TextStyle(fontSize: 20),
        border: OutlineInputBorder(),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: darkmode ? Colors.white : Colors.black),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: darkmode ? Colors.white : Colors.black),
        ),
      ),
    );
  }
}
