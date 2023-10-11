import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:classfindr/utils/routes.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:classfindr/pages/teacher.dart';
import 'package:classfindr/pages/Karate.dart';
import 'package:classfindr/pages/dance.dart';
import 'package:classfindr/pages/coaching.dart';
import 'package:classfindr/pages/painting.dart';

class usernamet extends StatefulWidget {
  _usernametState createState() => _usernametState();
}

class _usernametState extends State<usernamet> {
  final back = "assets/login.webp";
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController tusernameController = TextEditingController();
  TextEditingController tpasswordController = TextEditingController();
  late String username;

  @override
  void initState() {
    super.initState();
    SharedPreferencesManager.loadControllerValues();
  }

  bool _obscureText = false;
  void _toggle() {
    setState(() {
      _obscureText = !_obscureText; // Toggle the value
    });
  }

  void dispose() {
    tpasswordController.dispose();
    super.dispose();
  }

  void initState1() {
    super.initState();
    tpasswordController = TextEditingController();
  }

  getUsername(Username) {
    this.username = Username;
  }

  bool isUsernameAlreadyTaken = false;

  createUsername() async {
    final username = tusernameController.text;
    final usernameExists = await isUsernameTaken(username);

    setState(() {
      isUsernameAlreadyTaken = usernameExists;
    });

    if (!usernameExists) {
      // Username is unique, create it in Firestore
      DocumentReference documentReference =
      FirebaseFirestore.instance.collection("teachers_data").doc(username);

      Map<String, dynamic> teachers = {
        "TeacherUsername": username,
        "selectedclass":
        selectedclass, // Replace with the actual value for selectedclass

        "tpassword": tpasswordController.text,
        "tname": tnameController
            .text, // Replace with the actual value from tnameController
        "tlname": tlnameController
            .text, // Replace with the actual value from tlnameController
        "tphone": tphoneController
            .text, // Replace with the actual value from tphoneController
        /*"tselectedGender":
        tselectedGender,*/ // Replace with the actual value for selectedGender
        "tselectedDate":
        tselectedDate, // Replace with the actual value for selectedDate
        "thomeAddress": thomeAddressController
            .text, // Replace with the actual value from homeAddressController
        "tclassAddress": tclassAddressController
            .text, // Replace with the actual value from classAddressController
        "tcity": tcityController
            .text, // Replace with the actual value from cityController
        "tpincode": tpincodeController
            .text, // Replace with the actual value from pincodeController
        // Continue adding values for other fields in the same way

        "tcity1": tcity1Controller
            .text, // Replace with the actual value from city1Controller
        "tpincode1": tpincode1Controller
            .text, // Replace with the actual value from pincode1Controller
        "tclass2Address": tclass2AddressController
            .text, // Replace with the actual value from class2AddressController
        "tcity2": tcity2Controller
            .text, // Replace with the actual value from city2Controller
        "tpincode2": tpincode2Controller
            .text, // Replace with the actual value from pincode2Controller
        "morningStart": morningStartController
            .text, // Replace with the actual value from morningStartController
        "morningEnd": morningEndController
            .text, // Replace with the actual value from morningEndController
        "afternoonStart": afternoonStartController
            .text, // Replace with the actual value from afternoonStartController
        "afternoonEnd": afternoonEndController
            .text, // Replace with the actual value from afternoonEndController
        "eveningStart": eveningStartController
            .text, // Replace with the actual value from eveningStartController
        "eveningEnd": eveningEndController
            .text, // Replace with the actual value from eveningEndController
        "nightStart": nightStartController
            .text, // Replace with the actual value from nightStartController
        "nightEnd": nightEndController.text,

        'danceType': danceTypeController.text,
        'isd1Selected': isd1Selected,
        'isd2Selected': isd2Selected,
        'isd3Selected': isd3Selected,
        'isd4Selected': isd4Selected,
        'isd5Selected': isd5Selected,
        'numberOfStudents': dnumberOfStudentsController.text,
        'dclassDescription': dclassDescriptionController.text,
        'dselectedCertificate': dselectedCertificate.toString(),
        'dselectedExam': dselectedExam.toString(),

        'karateType': karateTypeController.text,
        'isk1Selected': isk1Selected,
        'isk2Selected': isk2Selected,
        'isk3Selected': isk3Selected,
        'isk4Selected': isk4Selected,
        'isk5Selected': isk5Selected,
        'dnumberOfStudents': knumberOfStudentsController.text,
        'kclassDescription': kclassDescriptionController.text,
        'kselectedCertificate': kselectedCertificate.toString(),
        'kselectedExam': kselectedExam.toString(),

        'medium': mediumController.text,
        'board': boardController.text,
        'standard': standardController.text,
        'isc1Selected': isc1Selected,
        'isc2Selected': isc2Selected,
        'isc3Selected': isc3Selected,
        'isc4Selected': isc4Selected,
        'isc5Selected': isc5Selected,
        'isc6Selected': isc6Selected,
        'isc7Selected': isc7Selected,
        'isc8Selected': isc8Selected,
        'subjects': subjectsController.text,
        'cdescription': descriptionController.text,
        'cstudentsPerBatch': studentsPerBatchController.text,
        'cselectedCertificate': cselectedCertificate.toString(),
        'cselectedBatch': cselectedBatch.toString(),
        'cselectedAverageResult': selectedAverageResultController.text,


      };

      await documentReference.set(teachers);
      print("$username created");

      Navigator.pushNamed(context, MyRoutes.homeRoute);
    }
  }

  Future<bool> isUsernameTaken(String username) async {
    final snapshot = await FirebaseFirestore.instance
        .collection("teacher_data")
        .doc(username)
        .get();

    return snapshot.exists;
  }

  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      double fontSize = MediaQuery.of(context).size.width * 0.05;

      return Scaffold(
        body: Container(
          color: Colors.white,
          child: SingleChildScrollView(
            child: Form(
              key: _formKey, // Assign the form key
              child: Column(
                children: <Widget>[
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 5.h,
                      horizontal: 0.w,
                    ),
                  ),
                  Positioned(
                    top: 0,
                    left: 10,
                    child: Image.asset(
                      back,
                      width: 450,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 2.h,
                      horizontal: 0.h,
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.person_2,
                        color: Color(0xFF6F35A5), size: 40),
                    title: Container(
                      child: TextFormField(
                        controller: tusernameController,
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          labelText: "Username",
                          labelStyle: GoogleFonts.baskervville(
                              color: Color(0xFF6F35A5),
                              fontWeight: FontWeight.w500),
                          hintStyle: GoogleFonts.baskervville(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(40),
                            borderSide: BorderSide(
                              width: 1,
                              color: Color(0xFF6910a8),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(40),
                              borderSide: BorderSide(
                                width: 1,
                                color: Color(0xFF6910a8),
                              )),
                          prefixText: 'T-',
                          errorText: isUsernameAlreadyTaken
                              ? 'This username is already taken.'
                              : null,
                        ),
                        onChanged: (String Username) {
                          Username = "T-" + Username;
                          getUsername(Username);
                        },
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 1.h,
                      horizontal: 0.h,
                    ),
                  ),
                  ListTile(
                      leading: const Icon(Icons.lock,
                          color: Color(0xFF6F35A5), size: 40),
                      title: Container(
                          child: TextFormField(
                            controller: tpasswordController,
                            obscureText: _obscureText,
                            textInputAction: TextInputAction.done,
                            decoration: InputDecoration(
                              labelText: "Password",
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscureText
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                ),
                                onPressed: _toggle,
                              ),
                              labelStyle: GoogleFonts.baskervville(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: fontSize),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(40),
                                borderSide: BorderSide(
                                  width: 1,
                                  color: Color(0xFF6910a8),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(40),
                                  borderSide: BorderSide(
                                    width: 1,
                                    color: Color(0xFF6910a8),
                                  )),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter a password';
                              } else if (!isPasswordValid(value)) {
                                return 'Password must be at least 8 characters long \n and contain at least one letter and one number';
                              }
                              return null; // Return null if the input is valid
                            },
                          ))),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: ElevatedButton(
                      onPressed: () {
                        createUsername();
                      },
                      style: TextButton.styleFrom(
                          minimumSize: Size(60, 40),
                          backgroundColor: Color(0xFF907ad6)),
                      child: Text(
                        "  Next   ",
                        style: GoogleFonts.baskervville(
                            textStyle: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 2.h,
                      horizontal: 10.h,
                    ),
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

bool isPasswordValid(String password) {
  // Define a regular expression pattern for password validation
  // Password must contain at least one letter, one number, and be at least 8 characters long.
  final RegExp passwordRegex = RegExp(r'^(?=.[A-Za-z])(?=.\d).{8,}$');

  // Use the RegExp's 'hasMatch' method to check if the password is valid
  return passwordRegex.hasMatch(password);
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
    selectedclass = _prefs!.getString('selectedclass') ?? " ";
    tnameController.text = _prefs!.getString('tname') ?? '';
    tlnameController.text = _prefs!.getString('tlname') ?? '';
    tphoneController.text = _prefs!.getString('tphone') ?? '';

    /*String? genderValue = _prefs!.getString('tselectedGender');
    if (genderValue != null) {
      tselectedGender =
      genderValue == 'Gender.male' ? Gender.male : Gender.female;
    }*/

    String? selectedDateString = _prefs!.getString('tselectedDate');
    tselectedDate = selectedDateString != null
        ? DateTime.tryParse(selectedDateString)
        : null;

    tnumberOfBranches = _prefs!.getInt('tnumberOfBranches') ?? 0;
    thomeAddressController.text = _prefs!.getString('thomeAddress') ?? "";
    tclassAddressController.text = _prefs!.getString('tclassAddress') ?? "";
    tcityController.text = _prefs!.getString('tcity') ?? "";
    tpincodeController.text = _prefs!.getString('tpincode') ?? "";
    tcity1Controller.text = _prefs!.getString('tcity1') ?? "";
    tpincode1Controller.text = _prefs!.getString('tpincode1') ?? "";
    tclass2AddressController.text = _prefs!.getString('tclass2Address') ?? "";
    tcity2Controller.text = _prefs!.getString('tcity2') ?? "";
    tpincode2Controller.text = _prefs!.getString('tpincode2') ?? "";

    morningStartController.text = _prefs!.getString('morningStart') ?? "";
    morningEndController.text = _prefs!.getString('morningEnd') ?? "";
    afternoonStartController.text = _prefs!.getString('afternoonStart') ?? "";
    afternoonEndController.text = _prefs!.getString('afternoonEnd') ?? "";
    eveningStartController.text = _prefs!.getString('eveningStart') ?? "";
    eveningEndController.text = _prefs!.getString('eveningEnd') ?? "";
    nightStartController.text = _prefs!.getString('nightStart') ?? "";
    nightEndController.text = _prefs!.getString('nightEnd') ?? "";

    danceTypeController.text = _prefs?.getString('danceType') ?? '';
    isd1Selected = _prefs?.getBool('isd1Selected') ?? false;
    isd2Selected = _prefs?.getBool('isd2Selected') ?? false;
    isd3Selected = _prefs?.getBool('isd3Selected') ?? false;
    isd4Selected = _prefs?.getBool('isd4Selected') ?? false;
    isd5Selected = _prefs?.getBool('isd5Selected') ?? false;
    dnumberOfStudentsController.text =
        _prefs?.getString('dnumberOfStudents') ?? '';
    dclassDescriptionController.text =
        _prefs?.getString('dclassDescription') ?? '';
    dselectedCertificate = dCertificate.values.firstWhere(
          (value) => value.toString() == _prefs?.getString('dselectedCertificate'),
      orElse: () => dCertificate.yes,
    );
    dselectedExam = dExam.values.firstWhere(
          (value) => value.toString() == _prefs?.getString('dselectedExam'),
      orElse: () => dExam.yes,
    );

  //   karateTypeController.text = _prefs!.getString('karateType') ?? '';
  //   isk1Selected = _prefs!.getBool('isk1Selected') ?? false;
  //   isk2Selected = _prefs!.getBool('isk2Selected') ?? false;
  //   isk3Selected = _prefs!.getBool('isk3Selected') ?? false;
  //   isk4Selected = _prefs!.getBool('isk4Selected') ?? false;
  //   isk5Selected = _prefs!.getBool('isk5Selected') ?? false;
  //   knumberOfStudentsController.text =
  //       _prefs!.getString('knumberOfStudents') ?? '';
  //   kclassDescriptionController.text =
  //       _prefs!.getString('kclassDescription') ?? '';
  //   kselectedCertificate = kCertificate.values.firstWhere(
  //         (value) => value.toString() == _prefs!.getString('kselectedCertificate'),
  //     orElse: () => kCertificate.yes,
  //   );
  //   kselectedExam = kExam.values.firstWhere(
  //         (value) => value.toString() == _prefs!.getString('kselectedExam'),
  //     orElse: () => kExam.yes,
  //   );
  //
  //   mediumController.text = _prefs?.getString('medium') ?? '';
  //   boardController.text = _prefs?.getString('board') ?? '';
  //   standardController.text = _prefs?.getString('standard') ?? '';
  //   isc1Selected = _prefs?.getBool('isc1Selected') ?? false;
  //   isc2Selected = _prefs?.getBool('isc2Selected') ?? false;
  //   isc3Selected = _prefs?.getBool('isc3Selected') ?? false;
  //   isc4Selected = _prefs?.getBool('isc4Selected') ?? false;
  //   isc5Selected = _prefs?.getBool('isc5Selected') ?? false;
  //   isc6Selected = _prefs?.getBool('isc6Selected') ?? false;
  //   isc7Selected = _prefs?.getBool('isc7Selected') ?? false;
  //   isc8Selected = _prefs?.getBool('isc8Selected') ?? false;
  //   subjectsController.text = _prefs?.getString('subjects') ?? '';
  //   descriptionController.text = _prefs?.getString('cdescription') ?? '';
  //   studentsPerBatchController.text =
  //       _prefs?.getString('cstudentsPerBatch') ?? '';
  //   cselectedCertificate = cCertificate.values.firstWhere(
  //         (value) => value.toString() == _prefs?.getString('cselectedCertificate'),
  //     orElse: () => cCertificate.yes,
  //   );
  //   cselectedBatch = cBatch.values.firstWhere(
  //         (value) => value.toString() == _prefs?.getString('cselectedBatch'),
  //     orElse: () => cBatch.yes,
  //   );
  //   selectedAverageResultController.text =
  //       _prefs?.getString('cselectedAverageResult') ?? '';
   }
}
