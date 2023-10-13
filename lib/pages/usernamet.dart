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
    SharedPreferencesManager.tgetControllerValues();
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
        "Teacher_Name": tnameController.text + tlnameController.text,
        "T-BOD": tselectedDate.toString(),
        "t-Gender": tselectedGender.toString(),
        "Home-Addr": thomeAddressController.text,
        "Home-city": tcityController.text,
        "Home-pincode": tpincodeController.text,
        "Class-name": tclassnameController.text,
        "Class-Address": tclassAddressController.text,
        "Class-city": tcity1Controller.text,
        "Class-pincode": tpincode1Controller.text,
        "Class2Address": tclass2AddressController.text,
        "Class2city": tcity2Controller.text,
        "Class2pincode": tpincode2Controller.text,
        "Morning-Batch":
            morningStartController.text + morningEndController.text,
        "Noon-Batch":
            afternoonStartController.text + afternoonEndController.text,
        "Evening-Batch":
            eveningStartController.text + eveningEndController.text,
        "Night-Batch": nightStartController.text + nightEndController.text,
        "danceType": danceTypeController.text,
        "Below5year": isd1Selected,
        "5-18year": isd2Selected,
        "19-30year": isd3Selected,
        "Above30year": isd4Selected,
        "NoAgeBar": isd5Selected,
        'numberOfStudents': dnumberOfStudentsController.text,
        'dclassDescription': dclassDescriptionController.text,
        'dselectedCertificate': dselectedCertificate.toString(),
        'dselectedExam': dselectedExam.toString(),
      };
      print(teachers);
      print(tlnameController.text);
      //   "TeacherUsername": username,
      //   "selectedclass":
      //       selectedclass, // Replace with the actual value for selectedclass
      //   "tpassword": tpasswordController.text,
      //   "tname": tnameController
      //       .text, // Replace with the actual value from tnameController
      //   "tlname": tlnameController
      //       .text, // Replace with the actual value from tlnameController
      //   "tphone": tphoneController
      //       .text, // Replace with the actual value from tphoneController
      //   /*"tselectedGender":
      //   tselectedGender,*/ // Replace with the actual value for selectedGender
      //   "tselectedDate":
      //       tselectedDate, // Replace with the actual value for selectedDate
      //   "thomeAddress": thomeAddressController
      //       .text, // Replace with the actual value from homeAddressController
      //   "tclassAddress": tclassAddressController
      //       .text, // Replace with the actual value from classAddressController
      //   "tcity": tcityController
      //       .text, // Replace with the actual value from cityController
      //   "tpincode": tpincodeController
      //       .text, // Replace with the actual value from pincodeController
      //   // Continue adding values for other fields in the same way

      //   "tcity1": tcity1Controller
      //       .text, // Replace with the actual value from city1Controller
      //   "tpincode1": tpincode1Controller
      //       .text, // Replace with the actual value from pincode1Controller
      //   "tclass2Address": tclass2AddressController
      //       .text, // Replace with the actual value from class2AddressController
      //   "tcity2": tcity2Controller
      //       .text, // Replace with the actual value from city2Controller
      //   "tpincode2": tpincode2Controller
      //       .text, // Replace with the actual value from pincode2Controller
      //   "morningStart": morningStartController
      //       .text, // Replace with the actual value from morningStartController
      //   "morningEnd": morningEndController
      //       .text, // Replace with the actual value from morningEndController
      //   "afternoonStart": afternoonStartController
      //       .text, // Replace with the actual value from afternoonStartController
      //   "afternoonEnd": afternoonEndController
      //       .text, // Replace with the actual value from afternoonEndController
      //   "eveningStart": eveningStartController
      //       .text, // Replace with the actual value from eveningStartController
      //   "eveningEnd": eveningEndController
      //       .text, // Replace with the actual value from eveningEndController
      //   "nightStart": nightStartController
      //       .text, // Replace with the actual value from nightStartController
      //   "nightEnd": nightEndController.text,

      //   'danceType': danceTypeController.text,
      //   'isd1Selected': isd1Selected,
      //   'isd2Selected': isd2Selected,
      //   'isd3Selected': isd3Selected,
      //   'isd4Selected': isd4Selected,
      //   'isd5Selected': isd5Selected,
      //   'numberOfStudents': dnumberOfStudentsController.text,
      //   'dclassDescription': dclassDescriptionController.text,
      //   'dselectedCertificate': dselectedCertificate.toString(),
      //   'dselectedExam': dselectedExam.toString(),

      //   'karateType': karateTypeController.text,
      //   'isk1Selected': isk1Selected,
      //   'isk2Selected': isk2Selected,
      //   'isk3Selected': isk3Selected,
      //   'isk4Selected': isk4Selected,
      //   'isk5Selected': isk5Selected,
      //   'dnumberOfStudents': knumberOfStudentsController.text,
      //   'kclassDescription': kclassDescriptionController.text,
      //   'kselectedCertificate': kselectedCertificate.toString(),
      //   'kselectedExam': kselectedExam.toString(),

      //   // 'medium': mediumController.text,
      //   // 'board': boardController.text,
      //   // 'standard': standardController.text,
      //   // 'isc1Selected': isc1Selected,
      //   // 'isc2Selected': isc2Selected,
      //   // 'isc3Selected': isc3Selected,
      //   // 'isc4Selected': isc4Selected,
      //   // 'isc5Selected': isc5Selected,
      //   // 'isc6Selected': isc6Selected,
      //   // 'isc7Selected': isc7Selected,
      //   // 'isc8Selected': isc8Selected,
      //   // 'subjects': subjectsController.text,
      //   // 'cdescription': descriptionController.text,
      //   // 'cstudentsPerBatch': studentsPerBatchController.text,
      //   // 'cselectedCertificate': cselectedCertificate.toString(),
      //   // 'cselectedBatch': cselectedBatch.toString(),
      //   // 'cselectedAverageResult': selectedAverageResultController.text,
      // };

      await documentReference.set(teachers);
      print("$username created");

      Navigator.pushNamed(context, MyRoutes.homeRoute);
    }
  }

  Future<bool> isUsernameTaken(String username) async {
    final snapshot = await FirebaseFirestore.instance
        .collection("teachers_data")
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
  static SharedPreferences? tprefs;

  // Initialize shared preferences
  static Future<void> init() async {
    tprefs = await SharedPreferences.getInstance();
  }

  static Future<void> tgetControllerValues() async {
    if (tprefs == null) {
      await init();
    }

    tnameController.text = tprefs!.getString('tname') ?? '';
    tlnameController.text = tprefs!.getString('tlname') ?? '';
    tselectedGender = tprefs!.getString('tselectedGender') == 'Gender.male'
        ? Gender.male
        : Gender.female;
    tselectedclass = tprefs!.getString('selectedclass') == 'Classes.Coaching'
        ? Classes.Coaching
        : Classes.Dance;
    tselectedDate = DateTime.tryParse(tprefs!.getString('tbirthdate') ?? '');
    tphoneController.text = tprefs!.getString('tphone') ?? '';
    temailController.text = tprefs!.getString('temail') ?? '';
    tclassnameController.text = tprefs!.getString('tclassname') ?? '';
    thomeAddressController.text = tprefs!.getString('thomeaddress') ?? '';
    tcityController.text = tprefs!.getString('tcity') ?? '';
    tpincodeController.text = tprefs!.getString('tpincode') ?? '';
    /*tselectedclass = tprefs!.getString('selectedclass') ?? '';*/
    tclassAddressController.text = tprefs!.getString('classaddress') ?? '';
    tcity1Controller.text = tprefs!.getString('classcity') ?? '';
    tpincode1Controller.text = tprefs!.getString('classpincode') ?? '';
    tnumberOfBranches =
        tprefs!.getInt('tnumberOfBranches') ?? 0; // Provide a default value
    tclass2AddressController.text = tprefs!.getString('classaddress2') ?? '';
    tcity2Controller.text = tprefs!.getString('classcity2') ?? '';
    tpincode2Controller.text = tprefs!.getString('classpincode2') ?? '';
    morningStartController.text = tprefs!.getString('morningtime') ?? '';
    morningEndController.text = tprefs!.getString('morningtime') ?? '';
    afternoonStartController.text = tprefs!.getString('afternoontime') ?? '';
    afternoonEndController.text = tprefs!.getString('afternoontime') ?? '';
    eveningStartController.text = tprefs!.getString('eveningtime') ?? '';
    eveningEndController.text = tprefs!.getString('eveningtime') ?? '';
    nightStartController.text = tprefs!.getString('nighttime') ?? '';
    nightEndController.text = tprefs!.getString('nighttime') ?? '';
    selectedprivate = tprefs!.getString('selectedprivate') == 'private.yes'
        ? private.yes
        : private.no;

    cmediumController.text = tprefs?.getString('medium') ?? '';
    cboardController.text = tprefs?.getString('board') ?? '';
    isc1Controller.text = tprefs?.getString('preschool') ?? '';
    isc2Controller.text = tprefs?.getString('1-4') ?? '';
    isc3Controller.text = tprefs?.getString('5-8') ?? '';
    isc4Controller.text = tprefs?.getString('9-10') ?? '';
    isc5Controller.text = tprefs?.getString('11-12(sci)') ?? '';
    isc6Controller.text = tprefs?.getString('11-12(comm)') ?? '';
    isc7Controller.text = tprefs?.getString('11-12(arts)') ?? '';
    isc8Controller.text = tprefs?.getString('others') ?? '';
    csubjectsController.text = tprefs?.getString('subjectstaught') ?? '';
    cdescriptionController.text =
        tprefs?.getString('coachingdescription') ?? '';
    cselectedCertificateController.text =
        tprefs?.getString('coachingcerti') ?? '';
    cselectedBatchController.text =
        tprefs?.getString('coachinggirlbatch') ?? '';
    cstudentsPerBatchController.text =
        tprefs?.getString('coachingstudentperbatch') ?? '';
    cselectedAverageResultController.text =
        tprefs?.getString('coachingavgresult') ?? '';

    karateTypeController.text = tprefs!.getString('karateType') ?? '';
    isk1Controller.text = tprefs!.getString('Below5year') ?? '';
    isk2Controller.text = tprefs!.getString('5-18year') ?? '';
    isk3Controller.text = tprefs!.getString('19-30year') ?? '';
    isk4Controller.text = tprefs!.getString('Above30years') ?? '';
    isk5Controller.text = tprefs!.getString('NoAgeBar') ?? '';
    knumberOfStudentsController.text =
        tprefs!.getString('knumberOfStudents') ?? '';
    kclassDescriptionController.text =
        tprefs!.getString('kclassDescription') ?? '';
    // kselectedCertificateController.text =
    //     (tprefs!.getString('kselectedCertificate') == 'kCertificate.yes'
    //         ? kCertificate.yes
    //         : kCertificate.no) as String;
    // kselectedExamController.text =
    //     (tprefs!.getString('kselectedExam') == 'kExam.yes'
    //         ? kExam.yes
    //         : kExam.no) as String;

    danceTypeController.text = tprefs!.getString('dancetype') ?? '';
    isd1Controller.text = tprefs!.getString('below5year') ?? '';
    isd2Controller.text = tprefs!.getString('5-18year') ?? '';
    isd3Controller.text = tprefs!.getString('19-30year') ?? '';
    isd4Controller.text = tprefs!.getString('Above30year') ?? '';
    isd5Controller.text = tprefs!.getString('NoAgeBar') ?? '';
    dnumberOfStudentsController.text =
        tprefs!.getString('dancestudentperbatch') ?? '';
    dclassDescriptionController.text =
        tprefs!.getString('dclassDescription') ?? '';

    dselectedCertificate = tprefs!.getString('dancecerti') == 'dCertificate.yes'
        ? dCertificate.yes
        : dCertificate.no;
    dselectedExam =
        tprefs!.getString('dexam') == 'dExam.yes' ? dExam.yes : dExam.no;

    paintingTypeController.text = tprefs!.getString('paintingType') ?? '';
    pnumberOfStudentsController.text =
        tprefs!.getString('pnumberOfStudents') ?? '';
    pclassDescriptionController.text =
        tprefs!.getString('pclassDescription') ?? '';
    isp1Controller.text = tprefs!.getString('isp1Selected') ?? '';
    isp2Controller.text = tprefs!.getString('isp2Selected') ?? '';
    isp3Controller.text = tprefs!.getString('isp3Selected') ?? '';
    isp4Controller.text = tprefs!.getString('isp4Selected') ?? '';
    isp5Controller.text = tprefs!.getString('isp5Selected') ?? '';
    // pselectedCertificateController.text =
    //     (tprefs!.getString('pselectedCertificate') == 'pCertificate.yes'
    //         ? pCertificate.yes
    //         : pCertificate.no) as String;
    // pselectedCertificateController.text =
    //     (tprefs!.getString('pselectedExam') == 'pExam.yes'
    //         ? pExam.yes
    //         : pExam.no) as String;
  }
}
