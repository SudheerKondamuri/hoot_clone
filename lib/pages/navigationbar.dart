import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:hoot_clone/pages/home_page.dart';
import 'package:hoot_clone/pages/hootmenu.dart';
import 'package:hoot_clone/pages/profile_page.dart';

class ToogleBar extends StatefulWidget {
  const ToogleBar({super.key});

  @override
  State<ToogleBar> createState() => _ToogleBarState();
}

class _ToogleBarState extends State<ToogleBar> {
  int myIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: myIndex,
        children: [HomePage(), HootMenu(), ProfilePage()],
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.green,
        onTap: (index) {
          setState(() {
            myIndex = index;
          });
        },
        backgroundColor: Color.fromRGBO(255, 255, 255, 1),
        currentIndex: myIndex,
        items: [
          BottomNavigationBarItem(icon: Icon(FeatherIcons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(
              FeatherIcons.menu, // ✅ Fixed widget.num
            ),
            label: 'Menu',
          ),
          BottomNavigationBarItem(
            icon: Icon(FeatherIcons.user),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
