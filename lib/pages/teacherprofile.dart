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
import 'package:classfindr/pages/student.dart';



bool isDark = false;
FilePickerResult? result;
String? filename;
PlatformFile? pickedfile;
bool isLoading = false;
File? filetodisplay;
bool filePicked = false;

class teacherprofile extends StatefulWidget {
  @override
  _teacherprofileState createState() => _teacherprofileState();
}
final pfp = "assets/pfp.jpg";

class _teacherprofileState extends State<teacherprofile> {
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

        tusernameController.text=userSnapshot['tusername'] ?? 'N/A';
        // tnameController.text = userSnapshot['tname'] ?? 'N/A';
        // tlnameController.text = userSnapshot['tlname'] ?? 'N/A';
        // //selectedDate = userSnapshot['date_of_birth'] ?? 'N/A';
        // temailController.text = userSnapshot['temail'] ??
        //     'N/A'; // Replace 'email' with the actual field name in Firestore
        //
        // tphoneController.text = userSnapshot['tphone'] ??
           // 'N/A'; // Replace 'phone_number' with the actual field name in Firestore
        // Replace 'address' with the actual field name in Firestore
        // _profileImageUrl = userSnapshot['profileImageUrl'] ?? '';*/

        setState(() {
          _user = currentUser;
        });
      } else {
        print(tusernameController.text);
      }
    }
  }
  final back = "assets/pfp";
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
                  "T-Profile",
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
                            child: Image.asset(
                              pfp,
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
                                "Teacher-${tusernameController.text}",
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
                                    '  PERSONAL DETAILS  ',
                                    style: GoogleFonts.baskervville(
                                        textStyle: TextStyle(
                                            color: isDark ? Colors.white : Colors.black,
                                            fontSize: fontSize,
                                            fontWeight: FontWeight.bold)),
                                  ),

                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 0.h,
                                      horizontal: 3.7.h,
                                    ),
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
                                        Navigator.pushNamed(context, MyRoutes.tpersonaldetails);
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
                                horizontal:0.h,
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
                                    '  INVITE YOUR FRIENDS  ',
                                    style: GoogleFonts.baskervville(
                                        textStyle: TextStyle(
                                            color: isDark ? Colors.white : Colors.black,
                                            fontSize: fontSize,
                                            fontWeight: FontWeight.bold)),
                                  ),

                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 0.h,
                                      horizontal: 2.5.h,
                                    ),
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
                                    '  LOG OUT    ',
                                    style: GoogleFonts.baskervville(
                                        textStyle: TextStyle(
                                            color: isDark ? Colors.white : Colors.black,
                                            fontSize: fontSize,
                                            fontWeight: FontWeight.bold)),
                                  ),

                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 0.h,
                                      horizontal: 8.4.h,
                                    ),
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
  static SharedPreferences? tprefs;

  // Initialize shared preferences
  static Future<void> init() async {
    tprefs = await SharedPreferences.getInstance();
  }
  static Future<void> loadControllerValues() async {
    if (tprefs == null) {
      await init();
    }
    // Load controller values
    // Define and initialize the following variables as needed:
    tusernameController.text = tprefs!.getString('tusername') ?? '';

  }
}