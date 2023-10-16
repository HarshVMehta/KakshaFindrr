import 'dart:io';
import 'package:classfindr/pages/logint.dart';
import 'package:classfindr/pages/teacher.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/routes.dart';
import 'package:classfindr/pages/username.dart';
//import 'package:classfindr/pages/logins.dart';
import 'package:classfindr/pages/student.dart';

import 'logint.dart';
enum Gender { male, female }
class TPersonalDetails extends StatefulWidget {
  @override
  _TPersonalDetailsState createState() => _TPersonalDetailsState();
}

int _currentIndex = 0;
class _TPersonalDetailsState extends State<TPersonalDetails> {
  @override
  void initState() {
    super.initState();
    SharedPreferencesManager.tgetControllerValues();
    fetchUserProfileData();
  }
  late User _user;
  bool isDark=false;
  Future<void> fetchUserProfileData() async {
    User? currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null) {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('teachers_data')
          .where('TeacherUsername',
          isEqualTo: 'T' +
              tusernameController
                  .text) // Replace 'username' with the actual field name in Firestore
          .limit(1)
          .get();
      if (querySnapshot.docs.isNotEmpty) {
        // Retrieve user data from the document
        var userSnapshot = querySnapshot.docs.first;
        tnameController.text = userSnapshot['tname'] ?? 'N/A';
        tlnameController.text = userSnapshot['tlname'] ?? 'N/A';

        temailController.text = userSnapshot['temail'] ??
            'N/A'; // Replace 'email' with the actual field name in Firestore
        tphoneController.text = userSnapshot['tphone'] ??
            'N/A'; // Replace 'phone_number' with the actual field name in Firestore
        thomeAddressController.text = userSnapshot['thomeaddress'] ??
            'N/A'; // Replace 'address' with the actual field name in Firestore

        // _profileImageUrl = userSnapshot['profileImageUrl'] ?? '';*/

        setState(() {
          _user = currentUser;
        });
      } else {
        print(tusernameController.text);
      }
    }
  }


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

              body: Stack(
                  children: [
                    Opacity(
                      opacity: 0.4,              // Background Image
                      child :Image.asset(
                        'assets/bg.jpg', // Replace with the path to your image asset
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                      ),
                    ),
                    ListView(
                      padding: EdgeInsets.all(16.0),
                      children: [
                        Center(

                          child: Text(
                            "${tnameController.text + " " + tlnameController.text}",
                            style: GoogleFonts.baskervville(
                                textStyle: TextStyle(
                                    color: isDark ? Colors.white : Color(0xFF6F35A5),
                                    fontSize: fontSize*2,
                                    fontWeight: FontWeight.w900
                                )
                            ),
                          ),

                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 0.2.h,
                            horizontal: 0.h,
                          ),
                        ),
                        Center(

                          child: Text(
                            "@${tusernameController.text}",
                            style: GoogleFonts.baskervville(
                                textStyle: TextStyle(
                                    color: isDark ? Colors.white : Color(0xFF6F35A5),
                                    fontSize: fontSize*1.5,
                                    fontWeight: FontWeight.w900
                                )
                            ),
                          ),

                        ),

                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 1.5.h,
                            horizontal: 0.h,
                          ),
                        ),
                        Card(
                          color: isDark ?  Color(0xFFe0aaff).withOpacity(0.5):Color(0xFFe0aaff).withOpacity(0.6),
                          child: ListTile(
                            title: Text("Phone: ${tphoneController.text}",
                              style: GoogleFonts.baskervville(
                                  textStyle: TextStyle(
                                      color: Colors.white,
                                      fontSize: fontSize*1.2,
                                      fontWeight: FontWeight.bold)
                              ),
                            ),),
                        ),

                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 0.7.h,
                            horizontal: 0.h,
                          ),
                        ),

                        Card(
                          color: isDark ?  Color(0xFFe0aaff).withOpacity(0.5):Color(0xFFe0aaff).withOpacity(0.6),
                          child: ListTile(
                            title: Text("Email: ${temailController.text}",style: GoogleFonts.baskervville(
                                textStyle: TextStyle(
                                    color: Colors.white,
                                    fontSize: fontSize*1.2,
                                    fontWeight: FontWeight.bold)
                            ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 0.7.h,
                            horizontal: 0.h,
                          ),
                        ),
                        Card(
                          color: isDark ?  Color(0xFFe0aaff).withOpacity(0.5):Color(0xFFe0aaff).withOpacity(0.6),
                          child: ListTile(
                            title: Text("Address: ${thomeAddressController.text}",
                              style: GoogleFonts.baskervville(
                                  textStyle: TextStyle(
                                      color: Colors.white,
                                      fontSize: fontSize*1.2,
                                      fontWeight: FontWeight.bold)
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 0.7.h,
                            horizontal: 0.h,
                          ),
                        ),
                        Card(
                          color: isDark ?  Color(0xFFe0aaff).withOpacity(0.5):Color(0xFFe0aaff).withOpacity(0.6),
                          child: ListTile(
                            title: Text(
                              "Gender: ${tselectedGender == Gender.male
                                  ? 'Male'
                                  : 'Female'}",
                              style: GoogleFonts.baskervville(
                                  textStyle: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: fontSize*1.2
                                  )
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 0.7.h,
                            horizontal: 0.h,
                          ),
                        ),
                        Card(
                          color: isDark ?  Color(0xFFe0aaff).withOpacity(0.5):Color(0xFFe0aaff).withOpacity(0.6),
                          child: ListTile(
                            title: Text("Birth Date: ${selectedDate.toString()}",
                              style: GoogleFonts.baskervville(
                                  textStyle: TextStyle(
                                      color: Colors.white,
                                      fontSize: fontSize*1.2,
                                      fontWeight: FontWeight.bold)
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 0.7.h,
                            horizontal: 0.h,
                          ),
                        ),

                        Card(
                          color: isDark ?  Color(0xFFe0aaff).withOpacity(0.5):Color(0xFFe0aaff).withOpacity(0.6),
                          child: ListTile(
                            title: Text("City: ${selectedCity ?? 'N/A'}",
                              style: GoogleFonts.baskervville(
                                  textStyle: TextStyle(
                                      color: Colors.white,
                                      fontSize: fontSize*1.2,
                                      fontWeight: FontWeight.bold)
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 0.7.h,
                            horizontal: 0.h,
                          ),
                        ),

                        Card(
                          color: isDark ?  Color(0xFFe0aaff).withOpacity(0.5):Color(0xFFe0aaff).withOpacity(0.6),
                          child: ListTile(
                            title: Text("Pincode: ${enteredPincode ?? 'N/A'}",
                              style: GoogleFonts.baskervville(
                                  textStyle: TextStyle(
                                      color: Colors.white,
                                      fontSize: fontSize*1.2,
                                      fontWeight: FontWeight.bold)
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ])
          )
      );
    });
  }
}

class SharedPreferencesManager {
  static SharedPreferences? tprefs;

  // Initialize shared preferences
  static Future<void> init() async {
    tprefs = await SharedPreferences.getInstance();
  }
  static Future<void> tgetControllerValues() async {
    if (tprefs == null) {
      await init();
    }
    // Load controller values
    // Define and initialize the following variables as needed:
    tnameController.text = tprefs!.getString('tname') ?? '';
    tusernameController.text = tprefs!.getString('tlusername') ?? '';
    thomeAddressController.text = tprefs!.getString('taddress') ?? '';
    tlnameController.text = tprefs!.getString('tlname') ?? '';
    tphoneController.text = tprefs!.getString('tphone') ?? '';
    temailController.text = tprefs!.getString('temail') ?? '';

    tselectedDate = DateTime.tryParse(tprefs!.getString('selectedDate') ?? '');

  }
}