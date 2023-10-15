
import 'package:classfindr/pages/profile.dart';
import 'package:classfindr/pages/student.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';

import '../utils/routes.dart';
import 'logins.dart';

class SPersonalDetails extends StatefulWidget {
  @override
  _SPersonalDetailsState createState() => _SPersonalDetailsState();
}

int _currentIndex = 0;
class _SPersonalDetailsState extends State<SPersonalDetails> {
  @override
  void initState() {
    super.initState();
    SharedPreferencesManager.loadControllerValues();
    fetchUserProfileData();
  }
  late User _user;

  Future<void> fetchUserProfileData() async {
    User? currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null) {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('students_data')
          .where('StudentUsername',
          isEqualTo: 'S' +
              lusernameController
                  .text) // Replace 'username' with the actual field name in Firestore
          .limit(1)
          .get();
      if (querySnapshot.docs.isNotEmpty) {
        // Retrieve user data from the document
        var userSnapshot = querySnapshot.docs.first;
        nameController.text = userSnapshot['name'] ?? 'N/A';
        lnameController.text = userSnapshot['lname'] ?? 'N/A';
        // _dateOfBirth = userSnapshot['date_of_birth'] ?? 'N/A';
        emailController.text = userSnapshot['email'] ??
            'N/A'; // Replace 'email' with the actual field name in Firestore
        phoneController.text = userSnapshot['phone'] ??
            'N/A'; // Replace 'phone_number' with the actual field name in Firestore
        addressController.text = userSnapshot['address'] ??
            'N/A'; // Replace 'address' with the actual field name in Firestore
        // _profileImageUrl = userSnapshot['profileImageUrl'] ?? '';*/

        setState(() {
          _user = currentUser;
        });
      } else {
        print(lusernameController.text);
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      final ThemeData themeData = ThemeData(
          useMaterial3: true,
          brightness: isDark ? Brightness.dark : Brightness.light);
      double fontSize = MediaQuery.of(context).size.width * 0.04; return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: themeData,
        home: Scaffold(
          appBar: AppBar(
            backgroundColor: Color(0xFF9966CC),
            leading: IconButton(
              onPressed: () {},
              icon: const Icon(LineAwesomeIcons.angle_left,color: Colors.white),
            ),
            title: Text(
              "Profile",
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
                    Icons.wb_sunny_outlined,color: Colors.white),
                selectedIcon: const Icon(
                    Icons.brightness_2_outlined,color: Colors.white),
              ),
            ],
          ),
          body: Container(
            child: Form(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 0.5.h,
                            horizontal: 0.h,
                          ),
                        ),
                        Center(
                          child:Text(
                            "Student-${lusernameController.text}",
                            style: GoogleFonts.baskervville(
                                textStyle: TextStyle(
                                    color: isDark ? Color(0xFFe0aaff) : Color(0xFF6F35A5),
                                    fontSize: 25,
                                    fontWeight: FontWeight.bold)
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 0.5.h,
                            horizontal: 0.h,
                          ),
                        ),
                        Text(
                          "Phone: ${phoneController.text}",
                          style: TextStyle(fontSize: 20),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 0.5.h,
                            horizontal: 0.h,
                          ),
                        ),
                        Text(
                          "Email: ${emailController.text}",
                          style: TextStyle(fontSize: 20),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 0.5.h,
                            horizontal: 0.h,
                          ),
                        ),
                        Text(
                          "Address: ${addressController.text}",
                          style: TextStyle(fontSize: 20),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 0.5.h,
                            horizontal: 0.h,
                          ),
                        ),
                        Text(
                          "Gender: ${selectedGender == Gender.male ? 'Male' : 'Female'}",
                          style: TextStyle(fontSize: 20),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 0.5.h,
                            horizontal: 0.h,
                          ),
                        ),
                        Text(
                          "Birth Date: ${selectedDate.toString()}",
                          style: TextStyle(fontSize: 20),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 0.5.h,
                            horizontal: 0.h,
                          ),
                        ),
                        Text(
                          "City: ${selectedCity ?? 'N/A'}",
                          style: TextStyle(fontSize: 20),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 0.5.h,
                            horizontal: 0.h,
                          ),
                        ),
                        Text(
                          "Pincode: ${enteredPincode ?? 'N/A'}",
                          style: TextStyle(fontSize: 20),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 3.h,
                      horizontal: 0.h,
                    ),
                  ),
                  BottomNavigationBar(
                    currentIndex: _currentIndex,
                    onTap: (index) {
                      setState(() {
                        _currentIndex = index;
                      });
                      if (index == 0) {
                        Navigator.pushReplacementNamed(
                            context, MyRoutes.homeRoute);
                      } else if (index == 1) {
                        Navigator.pushNamed(context, MyRoutes.membershipRoute);
                      } else if (index == 2) {
                        Navigator.pushNamed(context, MyRoutes.profileRoute);
                      }
                    },
                    items: [
                      BottomNavigationBarItem(
                        icon: Icon(Icons.home),
                        label: 'Home',
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Icons.card_giftcard),
                        label: 'Membership',
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Icons.person),
                        label: 'Profile',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),

      );
    });
  }
}

class SharedPreferencesManager {
  static SharedPreferences? _prefs;

  // Initialize shared preferences
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }
  static Future<void> loadControllerValues() async {
    if (_prefs == null) {
      await init();
    }
    // Load controller values
    // Define and initialize the following variables as needed:
    nameController.text = _prefs!.getString('name') ?? '';
    lusernameController.text = _prefs!.getString('lusername') ?? '';
    addressController.text = _prefs!.getString('address') ?? '';
    lnameController.text = _prefs!.getString('lname') ?? '';
    phoneController.text = _prefs!.getString('phone') ?? '';
    emailController.text = _prefs!.getString('email') ?? '';
    selectedGender = _prefs!.getString('selectedGender') == 'Gender.male'
        ? Gender.male
        : Gender.female;
    selectedDate = DateTime.tryParse(_prefs!.getString('selectedDate') ?? '');
    selectedCity = _prefs!.getString('selectedCity');
    enteredPincode = _prefs!.getString('enteredPincode');
  }
}