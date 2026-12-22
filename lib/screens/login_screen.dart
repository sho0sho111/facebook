import 'package:flutter/material.dart';
import '../widgets/custom_text_field.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool isPasswordVisible = false;

  String? emailError;
  String? passwordError;

  bool isValidEmail(String email) {
    return RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    ).hasMatch(email);
  }

  bool isValidPassword(String password) {
    return RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[^A-Za-z0-9]).+$',
    ).hasMatch(password);
  }

  void onLoginPressed() {
    setState(() {
      if (emailController.text.isEmpty) {
        emailError = 'Please enter your email';
      } else if (!isValidEmail(emailController.text)) {
        emailError = 'Please enter a valid email';
      } else {
        emailError = null;
      }

      if (passwordController.text.isEmpty) {
        passwordError = 'Please enter your password';
      } else if (!isValidPassword(passwordController.text)) {
        passwordError =
        'Password must contain uppercase, lowercase, number and special character';
      } else {
        passwordError = null;
      }
    });

    if (emailError == null && passwordError == null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const HomeScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SizedBox(
          width: 393,
          height: 852,
          child: Stack(
            children: [

              // Facebook Logo
              Positioned(
                top: 74,
                left: 147,
                child: Image.asset(
                  'assets/facebook.png',
                  width: 100,
                  height: 100,
                  fit: BoxFit.contain,
                ),
              ),

              // Email Text Field
              Positioned(
                top: 236,
                left: 20,
                child: CustomTextField(
                  hintText: 'Mobile Number or Email Address',
                  controller: emailController,
                  errorText: emailError,
                  onChanged: (value) {
                    setState(() {
                      if (value.isEmpty) {
                        emailError = null;
                      } else if (!isValidEmail(value)) {
                        emailError = 'Please enter a valid email';
                      } else {
                        emailError = null;
                      }
                    });
                  },
                ),
              ),

              // Password Text Field
              Positioned(
                top: 310,
                left: 20,
                child: CustomTextField(
                  hintText: 'Password',
                  controller: passwordController,
                  isPassword: true,
                  isVisible: isPasswordVisible,
                  onVisibilityPressed: () {
                    setState(() {
                      isPasswordVisible = !isPasswordVisible;
                    });
                  },
                  errorText: passwordError,
                  onChanged: (value) {
                    setState(() {
                      if (value.isEmpty) {
                        passwordError = null;
                      } else if (!isValidPassword(value)) {
                        passwordError =
                        'Password must contain uppercase, lowercase, number and special character';
                      } else {
                        passwordError = null;
                      }
                    });
                  },
                ),
              ),

              // Login Button
              Positioned(
                top: 400,
                left: 20,
                child: SizedBox(
                  width: 353,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: onLoginPressed,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1877F2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Log In',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),

              // Forgotten Password
              Positioned(
                top: 474,
                left: 114,
                child: SizedBox(
                  width: 167,
                  height: 18,
                  child: GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Password recovery'),
                        ),
                      );
                    },
                    child: const Center(
                      child: Text(
                        'Forgotten Password ?',
                        style: TextStyle(
                          color: Color(0xFF898F9C),
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Create Account Button
              Positioned(
                top: 716,
                left: 20,
                child: SizedBox(
                  width: 353,
                  height: 50,
                  child: OutlinedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Create Account'),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(
                        color: Color(0xFF1877F2),
                        width: 1,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'Create New Account',
                      style: TextStyle(
                        color: Color(0xFF1877F2),
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),

              // Meta Logo
              Positioned(
                top: 776,
                left: 147,
                child: Image.asset(
                  'assets/meta.png',
                  width: 98,
                  height: 40,
                  fit: BoxFit.contain,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}