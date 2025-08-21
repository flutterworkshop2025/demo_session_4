import 'package:demo_session_4/core/app_colors.dart';
import 'package:demo_session_4/home_page.dart';
import 'package:flutter/material.dart';

class Bottomnavigattion extends StatefulWidget {
  const Bottomnavigattion({super.key});

  @override
  State<Bottomnavigattion> createState() => _BottomnavigattionState();
}

class _BottomnavigattionState extends State<Bottomnavigattion> {
  int currentIndex = 0;

    List<Widget> screens = [
      HomePage(),
      Center(child: Text('Profile')),
      Center(child: Text('Settings')),
    ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: AppColors.mainColor,
        unselectedItemColor: AppColors.grey,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}
