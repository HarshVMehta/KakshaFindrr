import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum Certificate { yes, no }

enum Exam { yes, no }

class Painting extends StatefulWidget {
  @override
  _PaintingState createState() => _PaintingState();
}

TextEditingController paintingTypeController = TextEditingController();
TextEditingController numberOfStudentsController = TextEditingController();
TextEditingController classDescriptionController = TextEditingController();

TextEditingController isp1Controller = TextEditingController();
TextEditingController isp2Controller = TextEditingController();
TextEditingController isp3Controller = TextEditingController();
TextEditingController isp4Controller = TextEditingController();
TextEditingController isp5Controller = TextEditingController();
TextEditingController selectedCertificateController = TextEditingController();
TextEditingController selectedExamController = TextEditingController();

bool isp1Selected = false;
bool isp2Selected = false;
bool isp3Selected = false;
bool isp4Selected = false;
bool isp5Selected = false;

Certificate? selectedCertificate = Certificate.yes;
Exam? selectedExam = Exam.yes;

class _PaintingState extends State<Painting> {
  @override
  Widget build(BuildContext context) {
    double fontSize = MediaQuery.of(context).size.width * 0.04;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Type of Painting',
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
              controller: paintingTypeController,
              validator: (value) {
                if (value!.isEmpty) {
                  return 'Required';
                }
                return null; // Return null for valid input
              },
              decoration: InputDecoration(
                hintText: "Canvas, Glass painting, ...",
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
            'Select age of students you teach',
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
          value: isp1Selected,
          onChanged: (newValue) {
            setState(() {
              isp1Selected = newValue ?? false;
              isp1Controller.text = isp1Selected.toString(); // Added line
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
          value: isp2Selected,
          onChanged: (newValue) {
            setState(() {
              isp2Selected = newValue ?? false;
              isp2Controller.text = isp2Selected.toString(); // Added line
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
          value: isp3Selected,
          onChanged: (newValue) {
            setState(() {
              isp3Selected = newValue ?? false;
              isp3Controller.text = isp3Selected.toString(); // Added line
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
          value: isp4Selected,
          onChanged: (newValue) {
            setState(() {
              isp4Selected = newValue ?? false;
              isp4Controller.text = isp4Selected.toString(); // Added line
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
          value: isp5Selected,
          onChanged: (newValue) {
            setState(() {
              isp5Selected = newValue ?? false;
              isp5Controller.text = isp5Selected.toString(); // Added line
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
            'No. of students/batch',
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
            controller: numberOfStudentsController, // Added line
            validator: (value) {
              if (value!.isEmpty) {
                return 'Required';
              }
              return null;
            },
            keyboardType: TextInputType.number,
            decoration: new InputDecoration(
              hintText: "10,20.......",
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
            'Description of your class',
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
            controller: classDescriptionController, // Added line
            validator: (value) {
              if (value!.isEmpty) {
                return 'Required';
              }
              return null;
            },
            maxLines: 3,
            decoration: new InputDecoration(
              hintText: "A/c class......",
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
        Row(
          children: <Widget>[
            Text(
              'Certificate Provided By You :',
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
            Radio<Certificate>(
              activeColor: Color(0xFF6F35A5),
              value: Certificate.yes,
              groupValue: selectedCertificate,
              onChanged: (Certificate? value) {
                setState(() {
                  selectedCertificate = value;
                  selectedCertificateController.text =
                      selectedCertificate.toString(); // Added line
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
                      selectedCertificate.toString(); // Added line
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
        Row(
          children: <Widget>[
            Text(
              'Do you prepare students for exams :',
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
            Radio<Exam>(
              activeColor: Color(0xFF6F35A5),
              value: Exam.yes,
              groupValue: selectedExam,
              onChanged: (Exam? value) {
                setState(() {
                  selectedExam = value;
                  selectedExamController.text =
                      selectedExam.toString(); // Added line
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
                  selectedExamController.text =
                      selectedExam.toString(); // Added line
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
    _prefs!.setString('paintingType', paintingTypeController.text);
    _prefs!.setString('numberOfStudents', numberOfStudentsController.text);
    _prefs!.setString('classDescription', classDescriptionController.text);
    _prefs!.setBool('isp1Selected', isp1Selected);
    _prefs!.setBool('isp2Selected', isp2Selected);
    _prefs!.setBool('isp3Selected', isp3Selected);
    _prefs!.setBool('isp4Selected', isp4Selected);
    _prefs!.setBool('isp5Selected', isp5Selected);
    _prefs!
        .setString('selectedCertificate', selectedCertificateController.text);
    _prefs!.setString('selectedExam', selectedExamController.text);
  }

  // Retrieve values from SharedPreferences
  static Future<void> loadControllerValues() async {
    if (_prefs == null) {
      await init();
    }
    paintingTypeController.text = _prefs!.getString('paintingType') ?? '';
    numberOfStudentsController.text =
        _prefs!.getString('numberOfStudents') ?? '';
    classDescriptionController.text =
        _prefs!.getString('classDescription') ?? '';
    isp1Selected = _prefs!.getBool('isp1Selected') ?? false;
    isp2Selected = _prefs!.getBool('isp2Selected') ?? false;
    isp3Selected = _prefs!.getBool('isp3Selected') ?? false;
    isp4Selected = _prefs!.getBool('isp4Selected') ?? false;
    isp5Selected = _prefs!.getBool('isp5Selected') ?? false;
    selectedCertificateController.text =
        _prefs!.getString('selectedCertificate') ?? '';
    selectedExamController.text = _prefs!.getString('selectedExam') ?? '';
  }
}
