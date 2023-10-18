import 'package:flutter/material.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTabTapped;

  CustomBottomNavigationBar({required this.selectedIndex, required this.onTabTapped});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: selectedIndex,
      onTap: onTabTapped,
      items: [
        BottomNavigationBarItem(
          icon: Icon(
            Icons.home,
            color: selectedIndex == 0 ? Color(0xFF6F35A5) : null, // Set the color for the selected icon
          ),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(
            Icons.card_giftcard,
            color: selectedIndex == 1 ? Color(0xFF6F35A5) : null, // Set the color for the selected icon
          ),
          label: 'Membership',
        ),
        BottomNavigationBarItem(
          icon: Icon(
            Icons.person,
            color: selectedIndex == 2 ? Color(0xFF6F35A5) : null, // Set the color for the selected icon
          ),
          label: 'Profile',
        ),
      ],
      selectedItemColor: Color(0xFF6F35A5), // Color for the selected label
      unselectedItemColor: Colors.black,
    );
  }
}
