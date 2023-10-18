import 'package:classfindr/pages/adminhome.dart';
import 'package:firebase_auth/firebase_auth.dart';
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

TextEditingController tusernameController = TextEditingController();
TextEditingController tpasswordController = TextEditingController();

class _usernametState extends State<usernamet> {
  final back = "assets/login.webp";
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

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
    final username = "T" + tusernameController.text;
    final usernameExists = await isUsernameTaken(username);

    setState(() {
      isUsernameAlreadyTaken = usernameExists;
    });
    if (_formKey.currentState!.validate()) {
      if (!usernameExists) {
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: temailController.text,
          password: tpasswordController.text,
        );
        // Username is unique, create it in Firestore
        Navigator.pushReplacementNamed(context, MyRoutes.homeRoute);
      }
    }
  }

  Future<bool> isUsernameTaken(String username) async {
    final snapshot = await FirebaseFirestore.instance
        .collection("teachers_data")
        .doc(username)
        .get();

    return snapshot.exists;
  }

  cookiedata() async {
    DocumentReference requestCollection = FirebaseFirestore.instance
        .collection('class_registration_requests')
        .doc(username);

    Map<String, dynamic> user = {
      "TeacherUsername": username,
      "role": "Teacher",
      "Password": tpasswordController.text,
      "Teacher_Name": tnameController.text + tlnameController.text,
      "temail": temailController.text,
      "T-BOD": tselectedDate.toString(),
      "t-Gender": tselectedGender.toString(),
      "Home-Addr": thomeAddressController.text,
      "Home-city": tcityController.text,
      "Home-pincode": tpincodeController.text,
      "Class-name": tclassnameController.text,
      "Class-type": tselectedclass.toString(),
      "Class-Address": tclassAddressController.text,
      "Class-city": tcity1Controller.text,
      // "Class-pincode": tpincode1Controller.text,
      // "Class2Address": tclass2AddressController.text,
      // "Class2city": tcity2Controller.text,
      // "Class2pincode": tpincode2Controller.text,
      "Morning-Batch": morningStartController.text,
      "Noon-Batch": afternoonStartController.text,
      "Evening-Batch": eveningStartController.text,
      "Night-Batch": nightStartController.text,
      //dance
      "danceType": danceTypeController.text,
      "DBelow5year": isd1Selected,
      "D5-18year": isd2Selected,
      "D19-30year": isd3Selected,
      "DAbove30year": isd4Selected,
      "DNoAgeBar": isd5Selected,
      'DnumberOfStudents': dnumberOfStudentsController.text,
      'dclassDescription': dclassDescriptionController.text,
      'dselectedCertificate': dselectedCertificate.toString(),
      'dselectedExam': dselectedExam.toString(),
      //coaching
      "Cmedium": cmediumController.text,
      "Cboard": cboardController.text,
      "CPreschool": isc1Selected,
      "C1-4": isc2Selected,
      "C5-8": isc3Selected,
      "C9-10": isc4Selected,
      "C11-12(sci)": isc5Selected,
      "C11-12(comm)": isc6Selected,
      "C11-12(arts)": isc7Selected,
      "Cothers": isc8Selected,
      "CSubject": csubjectsController.text,
      "CDescription": cdescriptionController.text,
      "Cselectedcertificate": cselectedCertificate.toString(),
      "Cselectedbatch": cselectedBatch.toString(),
      "Cstudentperbatch": cstudentsPerBatchController.text,
      "Cselectedavgresult": cselectedAverageResultController.text,
      //karate
      "karatetype": karateTypeController.text,
      "kbelow5year": isk1Selected,
      "k5-18year": isk2Selected,
      "k19-30year": isk3Selected,
      "above30year": isk4Selected,
      "knoagebar": isk5Selected,
      "knumberofstudent": knumberOfStudentsController.text,
      "kclassdescription": kclassDescriptionController.text,
      "kselectedcertificate": kselectedCertificate.toString(),
      "kselectedExam": kselectedExam.toString(),
      //painting
      "paintingtype": paintingTypeController.text,
      "pnumberofstudents": pnumberOfStudentsController.text,
      "pclassdescription": pclassDescriptionController.text,
      "pbelow5year": isp1Selected,
      "p5-18year": isp2Selected,
      "p19-30year": isp3Selected,
      "pabove30year": isp4Selected,
      "pnoagebar": isp5Selected,
      "pselectedcertificate": pselectedCertificate.toString(),
      "pselectedexam": pselectedExam.toString(),
    };
    await requestCollection.set(user);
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
                          } else if (isPasswordValid(value)) {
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
                        cookiedata();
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
  // Minimum length of 8 characters
  if (password.length < 8) {
    return false;
  }

  // At least one uppercase letter
  if (!password.contains(RegExp(r'[A-Z]'))) {
    return false;
  }

  // At least one lowercase letter
  if (!password.contains(RegExp(r'[a-z]'))) {
    return false;
  }

  // At least one digit
  if (!password.contains(RegExp(r'[0-9]'))) {
    return false;
  }

  // At least one special character (e.g., !@#$%^&*)
  if (!password.contains(RegExp(r'[!@#\$%^&*]'))) {
    return false;
  }

  // No spaces
  if (password.contains(RegExp(r'\s'))) {
    return false;
  }

  // If all checks pass, the password is valid
  return true;
}

class SharedPreferencesManager {
  static SharedPreferences? tprefs;

  // Initialize shared preferences
  static Future<void> init() async {
    tprefs = await SharedPreferences.getInstance();
  }

  static Future<void> tsaveControllerValues() async {
    if (tprefs == null) {
      await init();
    }
    tprefs!.setString('tusername', tusernameController.text);
  }

  static Future<void> tgetControllerValues() async {
    if (tprefs == null) {
      await init();
    }
    tusernameController.text = tprefs!.getString('tusername') ?? '';
    tnameController.text = tprefs!.getString('tname') ?? '';
    tlnameController.text = tprefs!.getString('tlname') ?? '';
    tselectedGender = tprefs!.getString('tselectedGender') == 'Gender.male'
        ? Gender.male
        : Gender.female;
    String? selectedClassString = tprefs!.getString('selectedclass');
    if (selectedClassString != null) {
      switch (selectedClassString) {
        case 'Classes.Coaching':
          tselectedclass = Classes.Coaching;
          break;
        case 'Classes.Karate':
          tselectedclass = Classes.Karate;
          break;
        case 'Classes.Painting':
          tselectedclass = Classes.Painting;
          break;
        case 'Classes.Dance':
          tselectedclass = Classes.Dance;
          break;
        default:
          // Handle the case where the stored string doesn't match any enum value.
          break;
      }
    }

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
    // tnumberOfBranches =
    //     tprefs!.getInt('tnumberOfBranches') ?? 0; // Provide a default value
    // tclass2AddressController.text = tprefs!.getString('classaddress2') ?? '';
    // tcity2Controller.text = tprefs!.getString('classcity2') ?? '';
    // tpincode2Controller.text = tprefs!.getString('classpincode2') ?? '';
    morningStartController.text = tprefs!.getString('morningtime') ?? '';
    afternoonStartController.text = tprefs!.getString('afternoontime') ?? '';
    eveningStartController.text = tprefs!.getString('eveningtime') ?? '';
    nightStartController.text = tprefs!.getString('nighttime') ?? '';
    selectedprivate = tprefs!.getString('selectedprivate') == 'private.yes'
        ? private.yes
        : private.no;

//coaching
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
    cselectedCertificate =
        tprefs?.getString('coachingcerti') == 'cCertificate.yes'
            ? cCertificate.yes
            : cCertificate.no;
    cselectedBatch = tprefs?.getString('coachinggirlbatch') == 'cBatch.yes'
        ? cBatch.yes
        : cBatch.no;
    cstudentsPerBatchController.text =
        tprefs?.getString('coachingstudentperbatch') ?? '';
    cselectedAverageResultController.text =
        tprefs?.getString('coachingavgresult') ?? '';

//karate
    karateTypeController.text = tprefs!.getString('karateType') ?? '';
    isk1Controller.text = tprefs!.getString('kBelow5year') ?? '';
    isk2Controller.text = tprefs!.getString('k5-18year') ?? '';
    isk3Controller.text = tprefs!.getString('k19-30year') ?? '';
    isk4Controller.text = tprefs!.getString('kAbove30years') ?? '';
    isk5Controller.text = tprefs!.getString('kNoAgeBar') ?? '';
    knumberOfStudentsController.text =
        tprefs!.getString('knumberOfStudents') ?? '';
    kclassDescriptionController.text =
        tprefs!.getString('kclassDescription') ?? '';
    kselectedCertificate =
        tprefs!.getString('karatecerti') == 'kCertificate.yes'
            ? kCertificate.yes
            : kCertificate.no;
    kselectedExam =
        tprefs!.getString('kExam') == 'kExam.yes' ? kExam.yes : kExam.no;

//dance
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

//painting
    paintingTypeController.text = tprefs!.getString('paintingType') ?? '';
    pnumberOfStudentsController.text =
        tprefs!.getString('pnumberOfStudents') ?? '';
    pclassDescriptionController.text =
        tprefs!.getString('pclassDescription') ?? '';
    isp1Controller.text = tprefs!.getString('pbelow5year') ?? '';
    isp2Controller.text = tprefs!.getString('p5-18year') ?? '';
    isp3Controller.text = tprefs!.getString('p19-30year') ?? '';
    isp4Controller.text = tprefs!.getString('pabove30year') ?? '';
    isp5Controller.text = tprefs!.getString('pnoagebar') ?? '';
    pselectedCertificate =
        tprefs!.getString('pselectedCertificate') == 'pCertificate.yes'
            ? pCertificate.yes
            : pCertificate.no;
    pselectedExam = tprefs!.getString('pselectedExam') == 'pExam.yes'
        ? pExam.yes
        : pExam.no;
  }
}
