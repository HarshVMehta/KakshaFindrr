import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum kCertificate { yes, no }

enum kExam { yes, no }

class Karate extends StatefulWidget {
  @override
  _KarateState createState() => _KarateState();
}

TextEditingController karateTypeController = TextEditingController();
TextEditingController knumberOfStudentsController = TextEditingController();
TextEditingController kclassDescriptionController = TextEditingController();

TextEditingController isk1Controller = TextEditingController();
TextEditingController isk2Controller = TextEditingController();
TextEditingController isk3Controller = TextEditingController();
TextEditingController isk4Controller = TextEditingController();
TextEditingController isk5Controller = TextEditingController();
TextEditingController kselectedCertificateController = TextEditingController();
TextEditingController kselectedExamController = TextEditingController();

bool isk1Selected = false;
bool isk2Selected = false;
bool isk3Selected = false;
bool isk4Selected = false;
bool isk5Selected = false;

kCertificate? kselectedCertificate = kCertificate.yes;
kExam? kselectedExam = kExam.yes;

class _KarateState extends State<Karate> {
  @override
  Widget build(BuildContext context) {
    double fontSize = MediaQuery.of(context).size.width * 0.04;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          ' Type of Karate',
          textAlign: TextAlign.left,
          style: GoogleFonts.baskervville(
            fontWeight: FontWeight.bold,
            fontSize: fontSize,
            color: Color(0xFF6F35A5),
          ),
        ),
        Container(
          child: ListTile(
            title: TextFormField(
              controller: karateTypeController,
              validator: (value) {
                if (value!.isEmpty) {
                  return 'Required';
                }
                return null; // Return null for valid input
              },
              decoration: InputDecoration(
                hintText: "Shotokon, Ashihara.......",
                hintStyle: GoogleFonts.baskervville(color: Colors.grey),
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            vertical: 2.0,
            horizontal: 0.0,
          ),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            ' Select age of students you teach',
            textAlign: TextAlign.left,
            style: GoogleFonts.baskervville(
              fontWeight: FontWeight.bold,
              fontSize: fontSize,
              color: Color(0xFF6F35A5),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            vertical: 0.5,
            horizontal: 0.0,
          ),
        ),
        CheckboxListTile(
          activeColor: Color(0xFF6F35A5),
          title: Text(
            'Below 5 Years',
            style: GoogleFonts.baskervville(
              fontWeight: FontWeight.bold,
              fontSize: fontSize,
              color: Color(0xFF6F35A5),
            ),
          ),
          value: isk1Selected,
          onChanged: (newValue) {
            setState(() {
              isk1Selected = newValue ?? false;
              isk1Controller.text = isk1Selected.toString(); // Updated line
            });
          },
          visualDensity: VisualDensity(
            vertical: -4,
          ),
          controlAffinity: ListTileControlAffinity.leading,
        ),
        CheckboxListTile(
          activeColor: Color(0xFF6F35A5),
          title: Text(
            '5-18 Years',
            style: GoogleFonts.baskervville(
              fontWeight: FontWeight.bold,
              fontSize: fontSize,
              color: Color(0xFF6F35A5),
            ),
          ),
          value: isk2Selected,
          onChanged: (newValue) {
            setState(() {
              isk2Selected = newValue ?? false;
              isk2Controller.text = isk2Selected.toString(); // Updated line
            });
          },
          visualDensity: VisualDensity(
            vertical: -4,
          ),
          controlAffinity: ListTileControlAffinity.leading,
        ),
        CheckboxListTile(
          activeColor: Color(0xFF6F35A5),
          title: Text(
            '19-30 Years',
            style: GoogleFonts.baskervville(
              fontWeight: FontWeight.bold,
              fontSize: fontSize,
              color: Color(0xFF6F35A5),
            ),
          ),
          value: isk3Selected,
          onChanged: (newValue) {
            setState(() {
              isk3Selected = newValue ?? false;
              isk3Controller.text = isk3Selected.toString(); // Updated line
            });
          },
          visualDensity: VisualDensity(
            vertical: -4,
          ),
          controlAffinity: ListTileControlAffinity.leading,
        ),
        CheckboxListTile(
          activeColor: Color(0xFF6F35A5),
          title: Text(
            'Above 30 Year',
            style: GoogleFonts.baskervville(
              fontWeight: FontWeight.bold,
              fontSize: fontSize,
              color: Color(0xFF6F35A5),
            ),
          ),
          value: isk4Selected,
          onChanged: (newValue) {
            setState(() {
              isk4Selected = newValue ?? false;
              isk4Controller.text = isk4Selected.toString(); // Updated line
            });
          },
          visualDensity: VisualDensity(
            vertical: -4,
          ),
          controlAffinity: ListTileControlAffinity.leading,
        ),
        CheckboxListTile(
          activeColor: Color(0xFF6F35A5),
          title: Text(
            'No Age Bar',
            style: GoogleFonts.baskervville(
              fontWeight: FontWeight.bold,
              fontSize: fontSize,
              color: Color(0xFF6F35A5),
            ),
          ),
          value: isk5Selected,
          onChanged: (newValue) {
            setState(() {
              isk5Selected = newValue ?? false;
              isk5Controller.text = isk5Selected.toString(); // Updated line
            });
          },
          visualDensity: VisualDensity(
            vertical: -4,
          ),
          controlAffinity: ListTileControlAffinity.leading,
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            vertical: 2.0,
            horizontal: 0.0,
          ),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            ' No. of students/batch',
            textAlign: TextAlign.left,
            style: GoogleFonts.baskervville(
              fontWeight: FontWeight.bold,
              fontSize: fontSize,
              color: Color(0xFF6F35A5),
            ),
          ),
        ),
        new ListTile(
          title: new TextFormField(
            controller: knumberOfStudentsController,
            validator: (value) {
              if (value!.isEmpty) {
                return 'Required';
              }
              return null;
            },
            keyboardType: TextInputType.number,
            decoration: new InputDecoration(
              hintText: " 10,20.......",
              hintStyle: GoogleFonts.baskervville(color: Colors.grey),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            vertical: 2.0,
            horizontal: 0.0,
          ),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            ' Description of your class',
            textAlign: TextAlign.left,
            style: GoogleFonts.baskervville(
              fontWeight: FontWeight.bold,
              fontSize: fontSize,
              color: Color(0xFF6F35A5),
            ),
          ),
        ),
        new ListTile(
          title: new TextFormField(
            controller: kclassDescriptionController,
            validator: (value) {
              if (value!.isEmpty) {
                return 'Required';
              }
              return null;
            },
            maxLines: 3,
            decoration: new InputDecoration(
              hintText: " A/c class......",
              hintStyle: GoogleFonts.baskervville(color: Colors.grey),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            vertical: 0.5,
            horizontal: 10.0,
          ),
        ),
        Row(
          children: <Widget>[
            Text(
              ' Certificate Provided By You :',
              style: GoogleFonts.baskervville(
                textStyle: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6F35A5),
                ),
              ),
            ),
          ],
        ),
        Row(
          children: <Widget>[
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: 0.0,
                horizontal: 4.0,
              ),
            ),
            Radio<kCertificate>(
              activeColor: Color(0xFF6F35A5),
              value: kCertificate.yes,
              groupValue: kselectedCertificate,
              onChanged: (kCertificate? value) {
                setState(() {
                  kselectedCertificate = value;
                  kselectedCertificateController.text =
                      kselectedCertificate.toString();
                });
              },
            ),
            Text(
              'YES',
              style: GoogleFonts.baskervville(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: Color(0xFF6F35A5),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: 0.0,
                horizontal: 5.0,
              ),
            ),
            Radio<kCertificate>(
              activeColor: Color(0xFF6F35A5),
              value: kCertificate.no,
              groupValue: kselectedCertificate,
              onChanged: (kCertificate? value) {
                setState(() {
                  kselectedCertificate = value;
                  kselectedCertificateController.text =
                      kselectedCertificate.toString();
                });
              },
            ),
            Text(
              'NO',
              style: GoogleFonts.notoSerif(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: Color(0xFF6F35A5),
              ),
            ),
          ],
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            vertical: 0.5,
            horizontal: 10.0,
          ),
        ),
        Row(
          children: <Widget>[
            Text(
              ' Do you prepare students for exams :',
              style: GoogleFonts.baskervville(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: Color(0xFF6F35A5),
              ),
            ),
          ],
        ),
        Row(
          children: <Widget>[
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: 0.0,
                horizontal: 4.0,
              ),
            ),
            Radio<kExam>(
              activeColor: Color(0xFF6F35A5),
              value: kExam.yes,
              groupValue: kselectedExam,
              onChanged: (kExam? value) {
                setState(() {
                  kselectedExam = value;
                  kselectedExamController.text = kselectedExam.toString();
                });
              },
            ),
            Text(
              'YES',
              style: GoogleFonts.baskervville(
                textStyle: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6F35A5),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: 0.0,
                horizontal: 5.0,
              ),
            ),
            Radio<kExam>(
              activeColor: Color(0xFF6F35A5),
              value: kExam.no,
              groupValue: kselectedExam,
              onChanged: (kExam? value) {
                setState(() {
                  kselectedExam = value;
                  kselectedExamController.text = kselectedExam.toString();
                });
              },
            ),
            Text(
              'NO',
              style: GoogleFonts.baskervville(
                textStyle: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6F35A5),
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            vertical: 0.5,
            horizontal: 10.0,
          ),
        ),
      ],
    );
  }
}

class SharedPreferencesManager {
  static SharedPreferences? _prefs;

  // Initialize SharedPreferences
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Store values in SharedPreferences
  static Future<void> saveControllerValues() async {
    if (_prefs == null) {
      await init();
    }
    _prefs!.setString('karateType', karateTypeController.text);
    _prefs!.setBool('isk1Selected', isk1Selected);
    _prefs!.setBool('isk2Selected', isk2Selected);
    _prefs!.setBool('isk3Selected', isk3Selected);
    _prefs!.setBool('isk4Selected', isk4Selected);
    _prefs!.setBool('isk5Selected', isk5Selected);
    _prefs!.setString('knumberOfStudents', knumberOfStudentsController.text);
    _prefs!.setString('kclassDescription', kclassDescriptionController.text);
    _prefs!.setString('kselectedCertificate', kselectedCertificate.toString());
    _prefs!.setString('kselectedExam', kselectedExam.toString());
  }

  static Future<void> loadControllerValues() async {
    if (_prefs == null) {
      await init();
    }
    karateTypeController.text = _prefs!.getString('karateType') ?? '';
    isk1Selected = _prefs!.getBool('isk1Selected') ?? false;
    isk2Selected = _prefs!.getBool('isk2Selected') ?? false;
    isk3Selected = _prefs!.getBool('isk3Selected') ?? false;
    isk4Selected = _prefs!.getBool('isk4Selected') ?? false;
    isk5Selected = _prefs!.getBool('isk5Selected') ?? false;
    knumberOfStudentsController.text =
        _prefs!.getString('knumberOfStudents') ?? '';
    kclassDescriptionController.text =
        _prefs!.getString('kclassDescription') ?? '';
    kselectedCertificate = kCertificate.values.firstWhere(
          (value) => value.toString() == _prefs!.getString('kselectedCertificate'),
      orElse: () => kCertificate.no,
    );
    kselectedExam = kExam.values.firstWhere(
          (value) => value.toString() == _prefs!.getString('kselectedExam'),
      orElse: () => kExam.no,
    );
  }
}