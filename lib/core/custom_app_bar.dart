import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 120,
      collapsedHeight: 60,
      floating: true,
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      flexibleSpace: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxHeight < 101) return SizedBox();
          return Container(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: SizedBox(
                height: 40,
                child: TextField(
                  cursorColor: Colors.black38,
                  onTapOutside: (event) => FocusScope.of(context).unfocus(),
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search, color: Colors.black38),
                    hintText: "Search",
                    hintStyle: TextStyle(height: 1.2, color: Colors.black38),
                    fillColor: Color(0x10333333),
                    filled: true,
                    focusColor: Colors.black38,
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
      automaticallyImplyLeading: false,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Builder(
          builder: (BuildContext context) => IconButton(
            onPressed: () => Scaffold.of(context).openDrawer(),
            icon: Icon(Icons.menu),
            style: IconButton.styleFrom(backgroundColor: Color(0x30333333)),
          ),
        ),
      ),
      title: Text("Chats"),
      actions: [
        IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.camera_alt_rounded),
          style: IconButton.styleFrom(backgroundColor: Color(0x30333333)),
        ),
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.edit_rounded),
          style: IconButton.styleFrom(backgroundColor: Color(0x30333333)),
        ),
      ],
    );
  }
}
