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
import 'package:classfindr/pages/student.dart';

bool isDark = false;
FilePickerResult? result;
String? filename;
PlatformFile? pickedfile;
bool isLoading = false;
File? filetodisplay;
bool filePicked = false;

class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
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
        //selectedDate = userSnapshot['date_of_birth'] ?? 'N/A';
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

  void pickFile() async {
    try {
      setState(() {
        isLoading = true;
      });

      result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['png', 'jpg'],
        allowMultiple: false,
      );
      if (result != null) {
        filename = result!.files.first.name;
        pickedfile = result!.files.first;
        filetodisplay = File(pickedfile!.path.toString());
        print('File name $filename');
      }
      setState(() {
        isLoading = false;
      });
    } catch (e) {
      print(e);
    }
  }
  int _currentIndex = 0;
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
                    padding: EdgeInsets.symmetric(
                      vertical: 2.h,
                      horizontal: 0.h,
                    ),
                  ),
                  Stack(
                    children: [
                      pickedfile != null
                          ? ClipOval(
                        child: Image.file(
                          filetodisplay!,
                          width: 190.0,
                          height: 190.0,
                          fit: BoxFit.cover,
                        ),
                      )
                          : ClipOval(
                        child: Image.network(
                          'https://static.vecteezy.com/system/resources/previews/000/350/111/original/vector-male-student-icon.jpg',
                          width: 190.0,
                          height: 190.0,
                          fit: BoxFit.cover,
                        ),
                      ),

                      Positioned(
                        bottom: 3,
                        right: 3, // Adjust the right value as needed
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            // Background color of the circle
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xFFe0aaff),
                                spreadRadius: 2,
                                blurRadius: 2,
                                offset: Offset(0, 1),
                              ),
                            ],
                          ),
                          child: IconButton(
                            onPressed: pickFile,
                            icon: const Icon(
                              Icons.add_a_photo,

                              size: 30,
                             // color: isDark ? Color(0xFFe0aaff).withOpacity(0.4) : Color(0xFFe0aaff).withOpacity(0.3),
                              color: Colors.white, // Color of the icon
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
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
                            vertical: 2.h,
                            horizontal: 0.h,
                          ),
                        ),



                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18.0),
                            boxShadow: [
                              BoxShadow(
                                color: isDark ?  Color(0xFFe0aaff).withOpacity(0.2):Color(0xFFe0aaff).withOpacity(0.3), // Shadow color and opacity
                                spreadRadius: 2, // Spread radius
                                blurRadius: 3, // Blur radius
                                offset: Offset(0, 2), // Offset of the shadow
                              ),
                            ],
                          ),
                          child: Row(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                  vertical: 0.h,
                  horizontal: 1.h,
                ),
              ),
              Icon(
                Icons.switch_account, // Replace with your desired left icon
                color: isDark ? Colors.white : Color(0xFF6F35A5), // Icon color
                size: 30.0, // Adjust icon size as needed
              ),
              SizedBox(width: 10),

              Text(
                '  PERSONAL DETAILS                   ',
                style: GoogleFonts.baskervville(
                    textStyle: TextStyle(
                        color: isDark ? Colors.white : Colors.black,
                        fontSize: fontSize,
                        fontWeight: FontWeight.bold)),
              ),
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: isDark ?  Color(0xFFe0aaff).withOpacity(0.3):Color(0xFFe0aaff).withOpacity(0.3), // Shadow color and opacity
                                spreadRadius: 2, // Spread radius
                                blurRadius: 2, // Blur radius
                                offset: Offset(0, 1), // Offset of the shadow
                              ),
                            ],
                          ),

                          child:IconButton(
                            onPressed: () {
                              Navigator.pushNamed(context, MyRoutes.spersonal);
                            },
                            icon: Icon(
                              Icons.chevron_right, // Replace with your desired icon
                              size: 30.0,
                              color: isDark ? Colors.white : Color(0xFF6F35A5),// Adjust icon size as needed
                              //
                          ),
                        ),
                        ),
                      ],
                    ),
                        ),


                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 1.5.h,
                            horizontal: 0.h,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18.0),
                            boxShadow: [
                              BoxShadow(
                                color: isDark ?  Color(0xFFe0aaff).withOpacity(0.2):Color(0xFFe0aaff).withOpacity(0.3), // Shadow color and opacity
                                spreadRadius: 2, // Spread radius
                                blurRadius: 3, // Blur radius
                                offset: Offset(0, 2), // Offset of the shadow
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  vertical: 0.h,
                                  horizontal: 1.h,
                                ),
                              ),
                              Icon(
                                Icons.share_rounded, // Replace with your desired left icon
                                color: isDark ? Colors.white : Color(0xFF6F35A5), // Icon color
                                size: 30.0, // Adjust icon size as needed
                              ),
                              SizedBox(width: 10),

                              Text(
                                '  INVITE YOUR FRIENDS              ',
                                style: GoogleFonts.baskervville(
                                    textStyle: TextStyle(
                                        color: isDark ? Colors.white : Colors.black,
                                        fontSize: fontSize,
                                        fontWeight: FontWeight.bold)),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: isDark ?  Color(0xFFe0aaff).withOpacity(0.3):Color(0xFFe0aaff).withOpacity(0.3), // Shadow color and opacity
                                      spreadRadius: 2, // Spread radius
                                      blurRadius: 2, // Blur radius
                                      offset: Offset(0, 1), // Offset of the shadow
                                    ),
                                  ],
                                ),

                                child:IconButton(
                                  onPressed: () {
                                    Navigator.pushNamed(context, MyRoutes.spersonal);
                                  },
                                  icon: Icon(
                                    Icons.chevron_right, // Replace with your desired icon
                                    size: 30.0,
                                    color: isDark ? Colors.white : Color(0xFF6F35A5),// Adjust icon size as needed
                                    //
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),




                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 1.5.h,
                            horizontal: 0.h,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18.0),
                            boxShadow: [
                              BoxShadow(
                                color: isDark ?  Color(0xFFe0aaff).withOpacity(0.2):Color(0xFFe0aaff).withOpacity(0.3), // Shadow color and opacity
                                spreadRadius: 2, // Spread radius
                                blurRadius: 3, // Blur radius
                                offset: Offset(0, 2), // Offset of the shadow
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  vertical: 0.h,
                                  horizontal: 1.h,
                                ),
                              ),
                              Icon(
                                Icons.app_registration_outlined, // Replace with your desired left icon
                                color: isDark ? Colors.white : Color(0xFF6F35A5), // Icon color
                                size: 30.0, // Adjust icon size as needed
                              ),
                              SizedBox(width: 10),

                              Text(
                                '  REGISTER AS TEACHER            ',
                                style: GoogleFonts.baskervville(
                                    textStyle: TextStyle(
                                        color: isDark ? Colors.white : Colors.black,
                                        fontSize: fontSize,
                                        fontWeight: FontWeight.bold)),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: isDark ?  Color(0xFFe0aaff).withOpacity(0.3):Color(0xFFe0aaff).withOpacity(0.3), // Shadow color and opacity
                                      spreadRadius: 2, // Spread radius
                                      blurRadius: 2, // Blur radius
                                      offset: Offset(0, 1), // Offset of the shadow
                                    ),
                                  ],
                                ),

                                child:IconButton(
                                  onPressed: () {
                                    Navigator.pushNamed(context, MyRoutes.spersonal);
                                  },
                                  icon: Icon(
                                    Icons.chevron_right, // Replace with your desired icon
                                    size: 30.0,
                                    color: isDark ? Colors.white : Color(0xFF6F35A5),// Adjust icon size as needed
                                    //
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 1.5.h,
                            horizontal: 0.h,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18.0),
                            boxShadow: [
                              BoxShadow(
                                color: isDark ?  Color(0xFFe0aaff).withOpacity(0.2):Color(0xFFe0aaff).withOpacity(0.3), // Shadow color and opacity
                                spreadRadius: 2, // Spread radius
                                blurRadius: 3, // Blur radius
                                offset: Offset(0, 2), // Offset of the shadow
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  vertical: 0.h,
                                  horizontal: 1.h,
                                ),
                              ),
                              Icon(
                                Icons.logout_sharp , // Replace with your desired left icon
                                color: isDark ? Colors.white : Color(0xFF6F35A5), // Icon color
                                size: 30.0, // Adjust icon size as needed
                              ),
                              SizedBox(width: 10),

                              Text(
                                '  LOG OUT                                      ',
                                style: GoogleFonts.baskervville(
                                    textStyle: TextStyle(
                                        color: isDark ? Colors.white : Colors.black,
                                        fontSize: fontSize,
                                        fontWeight: FontWeight.bold)),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: isDark ?  Color(0xFFe0aaff).withOpacity(0.3):Color(0xFFe0aaff).withOpacity(0.3), // Shadow color and opacity
                                      spreadRadius: 2, // Spread radius
                                      blurRadius: 2, // Blur radius
                                      offset: Offset(0, 1), // Offset of the shadow
                                    ),
                                  ],
                                ),

                                child:IconButton(
                                  onPressed: () {
                                    Navigator.pushNamed(context, MyRoutes.spersonal);
                                  },
                                  icon: Icon(
                                    Icons.chevron_right, // Replace with your desired icon
                                    size: 30.0,
                                    color: isDark ? Colors.white : Color(0xFF6F35A5),// Adjust icon size as needed
                                    //
                                  ),
                                ),
                              ),
                            ],
                          ),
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
      )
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