import 'core/app_colors.dart';
import 'package:demo_session_4/core/custom_app_bar.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    //final args = ModalRoute.of(context)!.settings.arguments as Map;

    return Scaffold(
      backgroundColor: Colors.white,
      drawer: Drawer(
        child: Column(children: [DrawerHeader(child: Text("Hello"))]),
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            CustomAppBar(),
            SliverAppBar(
              automaticallyImplyLeading: false,
              expandedHeight: 100,
              toolbarHeight: 100,
              pinned: true,
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.white,
              flexibleSpace: Padding(
                padding: EdgeInsets.all(10),
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: 15,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        CircleAvatar(radius: 30),
                        Text(
                         "Jeff Zeft",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    );
                  },
                  separatorBuilder: (BuildContext context, int index) {
                    return SizedBox(width: 10);
                  },
                ),
              ),
            ),
            SliverList.separated(
              itemCount: 20,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: SizedBox(
                      width: 50,
                      child: Image.asset(
                        "assets/images/jeff.png",
                        fit: BoxFit.cover,
                        height: 50,
                      ),
                    ),
                  ),
                  title: Text("Jeff"),
                  subtitle: Text("sjnwmgmqkmfoqm"),
                  trailing: Text(
                    "${DateTime.now().hour}:${DateTime.now().minute}",
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(height: 10);
              },
            ),
            SliverFillRemaining(
              child: Center(
                child: SizedBox(
                  height: 100,
                  child: Text(
                    "You are up to date!",
                    style: TextStyle(fontSize: 40),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
