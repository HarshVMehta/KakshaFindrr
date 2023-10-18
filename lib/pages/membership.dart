import 'package:classfindr/pages/CustomBottomNavigationBar.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../utils/routes.dart';

class membership extends StatefulWidget {
  @override
  _membershipState createState() => _membershipState();
}

class _membershipState extends State<membership> {


  int _selectedIndex = 1; // Initialize with the correct initial index for this page

  void _onTabTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    if (index == 0) {
      Navigator.pushReplacementNamed(context, MyRoutes.homeRoute);
    }
    else if (index == 1) {
    }
    else if (index == 2) {
      Navigator.pushReplacementNamed(context, MyRoutes.profileRoute);
      // Do nothing or refresh the current page (optional)
    }
  }

  @override
  Widget build(BuildContext context) {
    double fontSize = MediaQuery.of(context).size.width * 0.04;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pushReplacementNamed(context, MyRoutes.homeRoute); // Navigate to the Home page
          },
          icon: Icon(Icons.arrow_back),
        ),
        backgroundColor: Color(0xFF7b2cbf),
        title: Text(
          'Membership',
          style: GoogleFonts.baskervville(
            textStyle: TextStyle(
              color: Colors.white,
              fontSize: fontSize*1.2,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      body: Center(
        child: Text("Membership Page Content"),


        ),
    bottomNavigationBar: CustomBottomNavigationBar(
    selectedIndex: _selectedIndex,
    onTabTapped: _onTabTapped,
      ),
    );
}
}