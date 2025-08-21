import 'package:demo_session_4/core/app_colors.dart';
import 'package:demo_session_4/home_page.dart';
import 'package:demo_session_4/features/auth/view/widgets/CustomINputForm.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  final nameController = TextEditingController();

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 30),
                Text(
                  "Let's Get Start!",
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.w700),
                ),
                SizedBox(height: 25),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      CustomInputForm(
                        key: ValueKey("1"),
                        title: "Full Name",
                        icon: Icons.person,
                        controller: nameController,
                      ),
                      SizedBox(height: 15),
                      CustomInputForm(
                        key: ValueKey("2"),
                        title: "Email",
                        icon: Icons.email,
                        controller: emailController,
                      ),
                      SizedBox(height: 15),
                      CustomInputForm(
                        key: ValueKey("3"),
                        title: "Password",
                        icon: Icons.lock,
                        controller: passwordController,
                        isPassword: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "this field can't be empty";
                          }
                          if (value.length < 6) {
                            return "Must be >6";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20),
                      GestureDetector(
                        onTap: () {
                          if (_formKey.currentState!.validate()) {
                            print(nameController.text);
                            Navigator.pushNamed(
                              context, '/'
                            );
                          }
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.mainColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Text(
                              "Sign up",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
