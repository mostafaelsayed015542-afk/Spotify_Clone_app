import 'package:flutter/material.dart';
import 'package:spotify/core/configs/theme/app_colors.dart';

class Button extends StatelessWidget {
  const Button({super.key,required this.onPressed, required this.title,  this.height});
  final void Function() onPressed;
  final String title;
  final double? height;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
        style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        minimumSize: Size.fromHeight(height?? 80),
        textStyle: const TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.bold,
          
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      child: Text(title),
    );
  }
}
