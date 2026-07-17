import 'package:flutter/material.dart';

class NavbartwoScreens extends StatelessWidget {
  const NavbartwoScreens({super.key});

  static const List<IconData> myIcons = [
    Icons.home,
    Icons.local_mall,
    Icons.forum,
    Icons.search,
    Icons.person,
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: myIcons.length,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 1, 31, 95),
          bottom: TabBar(
            labelColor: Colors.amber,
            unselectedLabelColor: Colors.white,
            indicatorColor: Colors.amberAccent,
            tabs: myIcons
                .map((iconsData) => Tab(icon: Icon(iconsData, size: 30)))
                .toList(),
          ),
        ),
        body: TabBarView(
          children: myIcons.map((iconData) {
            return Container(
              color: Colors.amber,
              child: Center(child: Icon(iconData, size: 50)),
            );
          }).toList(),
        ),
      ),
    );
  }
}
