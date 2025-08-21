import 'package:demo_session_4/core/app_colors.dart';
import 'package:flutter/material.dart';

class CustomInputForm extends StatelessWidget {
  final String title;
  final IconData icon;
  final TextEditingController controller;
  final bool isPassword;
  final String? Function(String?)? validator;

  const CustomInputForm({
    super.key,
    required this.title,
    required this.icon,
    required this.controller,
    this.isPassword = false,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        label: Text(
          title,
          style: TextStyle(
            color: AppColors.lightGrey,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        prefix: Icon(icon),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.mainColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
