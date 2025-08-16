import 'package:demo_session_4/widgets/CustomINputForm.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  final nameController = TextEditingController();

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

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
                        validator: (value){
                          if(value == null || value.isEmpty){
                            return "this field can't be empty";
                          }
                          if(value.length < 6){
                            return "Must be >8";
                          }
                          return null;
                        },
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
