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
import 'package:classfindr/pages/student.dart';

// enum Gender { male, female }
//
// TextEditingController nameController = TextEditingController();
// TextEditingController lnameController = TextEditingController();
// TextEditingController phoneController = TextEditingController();
// TextEditingController emailController = TextEditingController();
// TextEditingController AddressController = TextEditingController();
// Gender selectedGender = Gender.male;
// DateTime? selectedDate;
// String? selectedCity;
// String? enteredPincode;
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
  late User _user;

  Future<void> fetchUserProfileData() async {
    User? currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null) {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('students_data')
          .where('StudentUsername',
              isEqualTo: 'S-' +
                  usernameController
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
        // Handle the case where the username was not found
        // You can show an error message or take appropriate action
      }
    }
  }

  @override
  void initState() {
    super.initState();
    SharedPreferencesManager.loadControllerValues();
    fetchUserProfileData();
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
      double fontSize = MediaQuery.of(context).size.width * 0.04;
      return Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xFF7b2cbf),
          leading: IconButton(
            onPressed: () {},
            icon: const Icon(LineAwesomeIcons.angle_left),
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
        ),
        body: Container(
          child: SingleChildScrollView(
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
                                'https://th.bing.com/th/id/OIP.d2-OhdCHE3R6ICp3ZpEbuQHaHa?pid=ImgDet&w=173&h=173&c=7&dpr=1.3',
                                width: 190.0,
                                height: 190.0,
                                fit: BoxFit.cover,
                              ),
                            ),
                      Positioned(
                        child: IconButton(
                          onPressed: pickFile,
                          icon: const Icon(
                            Icons.add_a_photo,
                            size: 30,
                          ),
                        ),
                        bottom: -11,
                        left: 120,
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
                            vertical: 2.h,
                            horizontal: 0.h,
                          ),
                        ),
                        Text(
                          "Name: ${nameController.text} ${lnameController.text}",
                          style: TextStyle(fontSize: 20),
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
                      vertical: 9.5.h,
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
  static Future<void> loadControllerValues() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    usernameController.text = _prefs!.getString('username') ?? '';
    nameController.text = _prefs.getString('name') ?? '';
    lnameController.text = _prefs.getString('lname') ?? '';
    phoneController.text = _prefs.getString('phone') ?? '';
    emailController.text = _prefs.getString('email') ?? '';
    addressController.text = _prefs.getString('address') ?? '';
    selectedGender = _prefs.getString('selectedGender') == 'Gender.male'
        ? Gender.male
        : Gender.female;
    selectedDate = DateTime.tryParse(_prefs.getString('selectedDate') ?? '');
    selectedCity = _prefs.getString('selectedCity');
    enteredPincode = _prefs.getString('enteredPincode');
  }
}
