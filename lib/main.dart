import 'package:demo_session_4/core/BottomNavigattion.dart';
import 'package:demo_session_4/features/auth/view/Signup_screen.dart';
import 'package:flutter/material.dart';

import 'home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/signUp',
      routes: {
        '/': (context) => Bottomnavigattion(),
        '/signUp': (context) => SignupScreen(),
        '/home' : (context) => HomePage()
      },
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
      ),
      //home: SignupScreen(),
    );
  }
}
