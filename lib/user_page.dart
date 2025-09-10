import 'package:flutter/material.dart';

class MyTabBarApp extends StatelessWidget {
  const MyTabBarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // number of tabs
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green,
          title: const Text("TabBar Example"),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home), text: "Home"),
              Tab(icon: Icon(Icons.person), text: "Profile"),
              Tab(icon: Icon(Icons.settings), text: "Settings"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            Center(child: Text("Home Screen")),
            Center(child: Text("Profile Screen")),
            Center(child: Text("Settings Screen")),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          items: [
            
          ]
          ),
      ),
    );
  }
}
