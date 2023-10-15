import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:sizer/sizer.dart';

import '../utils/routes.dart';

class SPersonalDetails extends StatefulWidget {
  @override
  _SPersonalDetailsState createState() => _SPersonalDetailsState();
}

int _currentIndex = 0;
class _SPersonalDetailsState extends State<SPersonalDetails> {

  bool isDark=false;
  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      final ThemeData themeData = ThemeData(
          useMaterial3: true,
          brightness: isDark ? Brightness.dark : Brightness.light);
      double fontSize = MediaQuery
          .of(context)
          .size
          .width * 0.04;
      return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: themeData,
          home: Scaffold(
            appBar: AppBar(
              backgroundColor: Color(0xFF9966CC),
              leading: IconButton(
                onPressed: () {
                  Navigator.pushNamed(context, MyRoutes.profileRoute);
                },
                icon: const Icon(
                    LineAwesomeIcons.angle_left, color: Colors.white),
              ),
              title: Text(
                "Personal Details",
                style: GoogleFonts.baskervville(
                  textStyle: TextStyle(
                    color: Colors.white,
                    fontSize: fontSize * 1.4,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              actions: [
                IconButton(
                  isSelected: isDark,
                  onPressed: () {
                    setState(() {
                      isDark = !isDark;
                    });
                  },
                  icon: const Icon(
                      Icons.wb_sunny_outlined, color: Colors.white),
                  selectedIcon: const Icon(
                      Icons.brightness_2_outlined, color: Colors.white),
                ),
              ],
            ),

          )
      );
    });
  }
}