import 'dart:io';
import 'package:classfindr/pages/logins.dart';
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
import 'package:classfindr/pages/logins.dart';
import 'package:classfindr/pages/student.dart';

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
  bool isDark=false;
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
                opacity: 0.7,              // Background Image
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
                      "${nameController.text + " " + lnameController.text}",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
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
                  color: isDark ?  Colors.black.withOpacity(0.4):Color(0xFFF1E6FF),
                  child: ListTile(
                    title: Text("Phone: ${phoneController.text}"),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 0.7.h,
                    horizontal: 0.h,
                  ),
                ),

                Card(
                  color: isDark ?  Color(0xFFe0aaff).withOpacity(0.5):Color(0xFFF1E6FF),
                  child: ListTile(
                    title: Text("Email: ${emailController.text}"),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 0.7.h,
                    horizontal: 0.h,
                  ),
                ),
                Card(
                  color: isDark ?  Color(0xFFe0aaff).withOpacity(0.5):Color(0xFFF1E6FF),
                  child: ListTile(
                    title: Text("Address: ${addressController.text}"),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 0.7.h,
                    horizontal: 0.h,
                  ),
                ),
                Card(
                  color: isDark ?  Color(0xFFe0aaff).withOpacity(0.5):Color(0xFFF1E6FF),
                  child: ListTile(
                    title: Text(
                      "Gender: ${selectedGender == Gender.male
                          ? 'Male'
                          : 'Female'}",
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
                  color: isDark ?  Color(0xFFe0aaff).withOpacity(0.5):Color(0xFFF1E6FF),
                  child: ListTile(
                    title: Text("Birth Date: ${selectedDate.toString()}"),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 0.7.h,
                    horizontal: 0.h,
                  ),
                ),
                Card(
                  color: isDark ?  Color(0xFFe0aaff).withOpacity(0.5):Color(0xFFF1E6FF),
                  child: ListTile(
                    title: Text("City: ${selectedCity ?? 'N/A'}"),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 0.7.h,
                    horizontal: 0.h,
                  ),
                ),
                Card(
                  color: isDark ?  Color(0xFFe0aaff).withOpacity(0.5):Color(0xFFF1E6FF),
                  child: ListTile(
                    title: Text("Pincode: ${enteredPincode ?? 'N/A'}"),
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