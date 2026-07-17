import 'package:flutter/material.dart';

class NavbarScreen extends StatelessWidget {
  const NavbarScreen({super.key});

  static const List<IconData> myIcons = [
    Icons.home,
    Icons.settings,
    Icons.favorite,
    Icons.search,
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: myIcons.length,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.amber,
          bottom: TabBar(
            tabs: myIcons.map((iconData) => Tab(icon: Icon(iconData))).toList(),
          ),
        ),

        body: TabBarView(
          children: myIcons
              .map((iconData) => Center(child: Icon(iconData, size: 50)))
              .toList(),
        ),
      ),
    );
  }
}
