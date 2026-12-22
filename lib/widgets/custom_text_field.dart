import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final bool isPassword;
  final bool isVisible;
  final VoidCallback? onVisibilityPressed;
  final String? errorText;
  final Function(String)? onChanged;

  const CustomTextField({
    super.key,
    required this.hintText,
    required this.controller,
    this.isPassword = false,
    this.isVisible = false,
    this.onVisibilityPressed,
    this.errorText,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 353,
      height: 50,
      child: TextField(
        controller: controller,
        obscureText: isPassword && !isVisible,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(
            color: Color(0xFF898F9C),
            fontSize: 16,
          ),
          errorText: errorText,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: Color(0xFF898F9C),
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: Color(0xFF898F9C),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: Color(0xFF1877F2),
            ),
          ),
          suffixIcon: isPassword
              ? IconButton(
            onPressed: onVisibilityPressed,
            icon: Icon(
              isVisible
                  ? Icons.visibility
                  : Icons.visibility_off,
              color: const Color(0xFF898F9C),
            ),
          )
              : null,
        ),
      ),
    );
  }
}