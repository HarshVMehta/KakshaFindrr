import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum Certificate { yes, no }

enum Exam { yes, no }

class Dance extends StatefulWidget {
  @override
  _DanceState createState() => _DanceState();
}

TextEditingController danceTypeController = TextEditingController();
TextEditingController numberOfStudentsController = TextEditingController();
TextEditingController classDescriptionController = TextEditingController();

TextEditingController isd1Controller = TextEditingController();
TextEditingController isd2Controller = TextEditingController();
TextEditingController isd3Controller = TextEditingController();
TextEditingController isd4Controller = TextEditingController();
TextEditingController isd5Controller = TextEditingController();
TextEditingController selectedCertificateController = TextEditingController();
TextEditingController selectedExamController = TextEditingController();

bool isd1Selected = false;
bool isd2Selected = false;
bool isd3Selected = false;
bool isd4Selected = false;
bool isd5Selected = false;

Certificate? selectedCertificate = Certificate.yes;
Exam? selectedExam = Exam.yes;

class _DanceState extends State<Dance> {
  @override
  Widget build(BuildContext context) {
    double fontSize = MediaQuery.of(context).size.width * 0.04;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          ' Type of Dance',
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
              controller: danceTypeController,
              validator: (value) {
                if (value!.isEmpty) {
                  return 'Required';
                }
                return null; // Return null for valid input
              },
              decoration: InputDecoration(
                hintText: "western, classical, hiphop, ...",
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
          value: isd1Selected,
          onChanged: (newValue) {
            setState(() {
              isd1Selected = newValue ?? false;
              isd1Controller.text = isd1Selected.toString(); // Updated line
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
          value: isd2Selected,
          onChanged: (newValue) {
            setState(() {
              isd2Selected = newValue ?? false;
              isd2Controller.text = isd2Selected.toString(); // Updated line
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
          value: isd3Selected,
          onChanged: (newValue) {
            setState(() {
              isd3Selected = newValue ?? false;
              isd3Controller.text = isd3Selected.toString(); // Updated line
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
          value: isd4Selected,
          onChanged: (newValue) {
            setState(() {
              isd4Selected = newValue ?? false;
              isd4Controller.text = isd4Selected.toString(); // Updated line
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
          value: isd5Selected,
          onChanged: (newValue) {
            setState(() {
              isd5Selected = newValue ?? false;
              isd5Controller.text = isd5Selected.toString(); // Updated line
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
            controller: numberOfStudentsController,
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
            controller: classDescriptionController,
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
            horizontal: 0.0,
          ),
        ),
        Row(children: <Widget>[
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
        ]),
        Row(
          children: <Widget>[
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: 0.0,
                horizontal: 4.0,
              ),
            ),
            Radio<Certificate>(
              activeColor: Color(0xFF6F35A5),
              value: Certificate.yes,
              groupValue: selectedCertificate,
              onChanged: (Certificate? value) {
                setState(() {
                  selectedCertificate = value;
                  selectedCertificateController.text =
                      selectedCertificate.toString();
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
            Radio<Certificate>(
              activeColor: Color(0xFF6F35A5),
              value: Certificate.no,
              groupValue: selectedCertificate,
              onChanged: (Certificate? value) {
                setState(() {
                  selectedCertificate = value;
                  selectedCertificateController.text =
                      selectedCertificate.toString();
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
            horizontal: 0.0,
          ),
        ),
        Row(children: <Widget>[
          Text(
            ' Do you prepare students for exams :',
            style: GoogleFonts.baskervville(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6F35A5),
            ),
          ),
        ]),
        Row(
          children: <Widget>[
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: 0.0,
                horizontal: 4.0,
              ),
            ),
            Radio<Exam>(
              activeColor: Color(0xFF6F35A5),
              value: Exam.yes,
              groupValue: selectedExam,
              onChanged: (Exam? value) {
                setState(() {
                  selectedExam = value;
                  selectedExamController.text = selectedExam.toString();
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
            Radio<Exam>(
              activeColor: Color(0xFF6F35A5),
              value: Exam.no,
              groupValue: selectedExam,
              onChanged: (Exam? value) {
                setState(() {
                  selectedExam = value;
                  selectedExamController.text = selectedExam.toString();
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
            horizontal: 0.0,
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

    _prefs?.setString('danceType', danceTypeController.text);
    _prefs?.setBool('isd1Selected', isd1Selected);
    _prefs?.setBool('isd2Selected', isd2Selected);
    _prefs?.setBool('isd3Selected', isd3Selected);
    _prefs?.setBool('isd4Selected', isd4Selected);
    _prefs?.setBool('isd5Selected', isd5Selected);
    _prefs?.setString('numberOfStudents', numberOfStudentsController.text);
    _prefs?.setString('classDescription', classDescriptionController.text);
    _prefs?.setString('selectedCertificate', selectedCertificate.toString());
    _prefs?.setString('selectedExam', selectedExam.toString());
  }

  static Future<void> loadControllerValues() async {
    if (_prefs == null) {
      await init();
    }
    danceTypeController.text = _prefs?.getString('danceType') ?? '';
    isd1Selected = _prefs?.getBool('isd1Selected') ?? false;
    isd2Selected = _prefs?.getBool('isd2Selected') ?? false;
    isd3Selected = _prefs?.getBool('isd3Selected') ?? false;
    isd4Selected = _prefs?.getBool('isd4Selected') ?? false;
    isd5Selected = _prefs?.getBool('isd5Selected') ?? false;
    numberOfStudentsController.text =
        _prefs?.getString('numberOfStudents') ?? '';
    classDescriptionController.text =
        _prefs?.getString('classDescription') ?? '';
    selectedCertificate = Certificate.values.firstWhere(
      (value) => value.toString() == _prefs?.getString('selectedCertificate'),
      orElse: () => Certificate.yes,
    );
    selectedExam = Exam.values.firstWhere(
      (value) => value.toString() == _prefs?.getString('selectedExam'),
      orElse: () => Exam.yes,
    );
  }
}
