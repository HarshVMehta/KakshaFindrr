import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/routes.dart';

class CoachingForm extends StatefulWidget {
  @override
  _CoachingFormState createState() => _CoachingFormState();
}

TextEditingController mediumController = TextEditingController();
TextEditingController boardController = TextEditingController();
TextEditingController standardController = TextEditingController();
TextEditingController subjectsController = TextEditingController();
TextEditingController descriptionController = TextEditingController();
TextEditingController studentsPerBatchController = TextEditingController();

TextEditingController isc1Controller = TextEditingController();
TextEditingController isc2Controller = TextEditingController();
TextEditingController isc3Controller = TextEditingController();
TextEditingController isc4Controller = TextEditingController();
TextEditingController isc5Controller = TextEditingController();
TextEditingController isc6Controller = TextEditingController();
TextEditingController isc7Controller = TextEditingController();
TextEditingController isc8Controller = TextEditingController();
TextEditingController selectedCertificateController = TextEditingController();
TextEditingController selectedBatchController = TextEditingController();
TextEditingController selectedAverageResultController = TextEditingController();
TextEditingController selectedExamController = TextEditingController();

bool isc1Selected = false;
bool isc2Selected = false;
bool isc3Selected = false;
bool isc4Selected = false;
bool isc5Selected = false;
bool isc6Selected = false;
bool isc7Selected = false;
bool isc8Selected = false;

cCertificate? cselectedCertificate = cCertificate.yes;
cBatch? cselectedBatch = cBatch.yes;

String selectedAverage = "Below 60%";

enum cCertificate { yes, no }

enum cBatch { yes, no }

class _CoachingFormState extends State<CoachingForm> {
  // bool isAtLeastOneCheckboxSelected() {
  //   return isc1Selected ||
  //       isc2Selected ||
  //       isc3Selected ||
  //       isc4Selected ||
  //       isc5Selected ||
  //       isc6Selected ||
  //       isc7Selected ||
  //       isc8Selected;
  // }

  @override
  Widget build(BuildContext context) {
    double fontSize = MediaQuery.of(context).size.width * 0.04;
    return Column(
      children: <Widget>[
        Padding(
          padding: EdgeInsets.symmetric(
            vertical: 3.0,
            horizontal: 0.0,
          ),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            '   Medium you teach',
            textAlign: TextAlign.left,
            style: GoogleFonts.baskervville(
                fontWeight: FontWeight.bold,
                color: Color(0xFF6F35A5),
                fontSize: fontSize),
          ),
        ),
        new ListTile(
          //leading: const Icon(Icons.email,color: Colors.black,size: 40),
          title: new TextFormField(
            controller: mediumController,
            validator: (value) {
              if (value!.isEmpty) {
                return 'Required';
              }
            },
            decoration: new InputDecoration(
              hintText: " English,Gujarati.......",
              hintStyle: GoogleFonts.baskervville(
                  color: Colors.grey, fontSize: fontSize),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            vertical: 0.5,
            horizontal: 0.0,
          ),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            '   Board you cater',
            textAlign: TextAlign.left,
            style: GoogleFonts.baskervville(
                fontWeight: FontWeight.bold,
                color: Color(0xFF6F35A5),
                fontSize: fontSize),
          ),
        ),
        new ListTile(
          //leading: const Icon(Icons.email,color: Colors.black,size: 40),
          title: new TextFormField(
            controller: boardController,
            validator: (value) {
              if (value!.isEmpty) {
                return 'Required';
              }
            },
            decoration: new InputDecoration(
              hintText: " GSEB,CBSE.......",
              hintStyle: GoogleFonts.baskervville(
                  color: Colors.grey, fontSize: fontSize),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            vertical: 0.5,
            horizontal: 0.0,
          ),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            '   Standard you teach',
            textAlign: TextAlign.left,
            style: GoogleFonts.baskervville(
                fontWeight: FontWeight.bold,
                color: Color(0xFF6F35A5),
                fontSize: fontSize),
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
            'Pre-School',
            style: GoogleFonts.baskervville(
                fontWeight: FontWeight.bold,
                color: Color(0xFF6F35A5),
                fontSize: fontSize),
          ),
          value: isc1Selected,
          onChanged: (newValue) {
            setState(() {
              isc1Selected = newValue ?? false;
              isc1Controller.text = isc1Selected.toString();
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
            '1-4',
            style: GoogleFonts.baskervville(
                fontWeight: FontWeight.bold,
                color: Color(0xFF6F35A5),
                fontSize: fontSize),
          ),
          value: isc2Selected,
          onChanged: (newValue) {
            setState(() {
              isc2Selected = newValue ?? false;
              isc2Controller.text = isc2Selected.toString();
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
            '5-8',
            style: GoogleFonts.baskervville(
                fontWeight: FontWeight.bold,
                color: Color(0xFF6F35A5),
                fontSize: fontSize),
          ),
          value: isc3Selected,
          onChanged: (newValue) {
            setState(() {
              isc3Selected = newValue ?? false;
              isc3Controller.text = isc3Selected.toString();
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
            '9-10',
            style: GoogleFonts.baskervville(
                fontWeight: FontWeight.bold,
                color: Color(0xFF6F35A5),
                fontSize: fontSize),
          ),
          value: isc4Selected,
          onChanged: (newValue) {
            setState(() {
              isc4Selected = newValue ?? false;
              isc4Controller.text = isc4Selected.toString();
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
            '11-12(Science)',
            style: GoogleFonts.baskervville(
                fontWeight: FontWeight.bold,
                color: Color(0xFF6F35A5),
                fontSize: fontSize),
          ),
          value: isc5Selected,
          onChanged: (newValue) {
            setState(() {
              isc5Selected = newValue ?? false;
              isc5Controller.text = isc5Selected.toString();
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
            '11-12(Commerce)',
            style: GoogleFonts.baskervville(
                fontWeight: FontWeight.bold,
                color: Color(0xFF6F35A5),
                fontSize: fontSize),
          ),
          value: isc6Selected,
          onChanged: (newValue) {
            setState(() {
              isc6Selected = newValue ?? false;
              isc6Controller.text = isc6Selected.toString();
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
            '11-12(Arts)',
            style: GoogleFonts.baskervville(
                fontWeight: FontWeight.bold,
                color: Color(0xFF6F35A5),
                fontSize: fontSize),
          ),
          value: isc7Selected,
          onChanged: (newValue) {
            setState(() {
              isc7Selected = newValue ?? false;
              isc7Controller.text = isc7Selected.toString();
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
            'Others',
            style: GoogleFonts.baskervville(
                fontWeight: FontWeight.bold,
                color: Color(0xFF6F35A5),
                fontSize: fontSize),
          ),
          value: isc8Selected,
          onChanged: (newValue) {
            setState(() {
              isc8Selected = newValue ?? false;
              isc8Controller.text = isc8Selected.toString();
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
            '   Subjects/Courses taught by you',
            textAlign: TextAlign.left,
            style: GoogleFonts.baskervville(
                fontWeight: FontWeight.bold,
                color: Color(0xFF6F35A5),
                fontSize: fontSize),
          ),
        ),
        new ListTile(
          //leading: const Icon(Icons.email,color: Colors.black,size: 40),
          title: new TextFormField(
            controller: subjectsController,
            validator: (value) {
              if (value!.isEmpty) {
                return 'Required';
              }
            },
            keyboardType: TextInputType.text,
            decoration: new InputDecoration(
              hintText: " Maths,competitive exams(cmat).......",
              hintStyle: GoogleFonts.baskervville(
                  color: Colors.grey, fontSize: fontSize),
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
            '   Description of your class',
            textAlign: TextAlign.left,
            style: GoogleFonts.baskervville(
                fontWeight: FontWeight.bold,
                color: Color(0xFF6F35A5),
                fontSize: fontSize),
          ),
        ),
        new ListTile(
          //leading: const Icon(Icons.email,color: Colors.black,size: 40),
          title: new TextFormField(
            controller: descriptionController,
            validator: (value) {
              if (value!.isEmpty) {
                return 'Required';
              }
            },

            maxLines: 3, // Set the number of lines you want for your text area
            decoration: new InputDecoration(
              hintText: " A/c class......",
              hintStyle: GoogleFonts.baskervville(
                  color: Colors.grey, fontSize: fontSize),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            vertical: 2.0,
            horizontal: 0.0,
          ),
        ),
        Row(children: <Widget>[
          Text(
            '    Certificate provided by you :',
            style: GoogleFonts.baskervville(
              fontSize: fontSize,
              color: Color(0xFF6F35A5),
              fontWeight: FontWeight.bold,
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
            Radio<cCertificate>(
              activeColor: Color(0xFF6F35A5),
              value: cCertificate.yes,
              groupValue: cselectedCertificate,
              onChanged: (cCertificate? value) {
                setState(() {
                  cselectedCertificate = value;
                  selectedCertificateController.text =
                      cselectedCertificate.toString(); // Added line
                });
              },
            ),
            Text(
              'YES',
              style: GoogleFonts.baskervville(
                fontSize: fontSize,
                color: Color(0xFF6F35A5),
                fontWeight: FontWeight.bold,
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: 0.0,
                horizontal: 5.0,
              ),
            ),
            Radio<cCertificate>(
              activeColor: Color(0xFF6F35A5),
              value: cCertificate.no,
              groupValue: cselectedCertificate,
              onChanged: (cCertificate? value) {
                setState(() {
                  cselectedCertificate = value;
                  selectedCertificateController.text =
                      cselectedCertificate.toString(); // Added line
                });
              },
            ),
            Text(
              'NO',
              style: GoogleFonts.baskervville(
                fontSize: fontSize,
                color: Color(0xFF6F35A5),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            vertical: 2.0,
            horizontal: 0.0,
          ),
        ),
        Row(children: <Widget>[
          Text(
            '    Is there any batch for girls only :',
            style: GoogleFonts.baskervville(
              fontSize: fontSize,
              color: Color(0xFF6F35A5),
              fontWeight: FontWeight.bold,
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
            Radio<cBatch>(
              activeColor: Color(0xFF6F35A5),
              value: cBatch.yes,
              groupValue: cselectedBatch,
              onChanged: (cBatch? value) {
                setState(() {
                  cselectedBatch = value;
                  selectedBatchController.text =
                      cselectedBatch.toString(); // Added line
                });
              },
            ),
            Text(
              'YES',
              style: GoogleFonts.baskervville(
                textStyle: TextStyle(
                  fontSize: fontSize,
                  color: Color(0xFF6F35A5),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: 0.0,
                horizontal: 5.0,
              ),
            ),
            Radio<cBatch>(
              activeColor: Color(0xFF6F35A5),
              value: cBatch.no,
              groupValue: cselectedBatch,
              onChanged: (cBatch? value) {
                setState(() {
                  cselectedBatch = value;
                  selectedBatchController.text =
                      cselectedBatch.toString(); // Added line
                });
              },
            ),
            Text(
              'NO',
              style: GoogleFonts.baskervville(
                textStyle: TextStyle(
                  fontSize: fontSize,
                  color: Color(0xFF6F35A5),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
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
            '   No. of students/batch',
            textAlign: TextAlign.left,
            style: GoogleFonts.baskervville(
                fontWeight: FontWeight.bold,
                color: Color(0xFF6F35A5),
                fontSize: fontSize),
          ),
        ),
        new ListTile(
          //leading: const Icon(Icons.email,color: Colors.black,size: 40),
          title: new TextFormField(
            controller: studentsPerBatchController,
            validator: (value) {
              if (value!.isEmpty) {
                return 'Required';
              }
            },
            keyboardType: TextInputType.number,
            decoration: new InputDecoration(
              hintText: " 10,20.......",
              hintStyle: TextStyle(color: Colors.grey, fontSize: fontSize),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            vertical: 2.0,
            horizontal: 0.0,
          ),
        ),
        Row(children: <Widget>[
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              '   Average Results    ',
              textAlign: TextAlign.left,
              style: GoogleFonts.baskervville(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6F35A5),
                  fontSize: fontSize),
            ),
          ),
          DropdownButton<String>(
            value: selectedAverage,
            onChanged: (newValue) {
              setState(() {
                selectedAverage= newValue!;
                selectedAverageResultController.text= newValue;
              });
            },
            items: <String>[
              'Below 60%',
              'Between 60%-80%',
              'Above 80%',
            ].map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value,
                    style: GoogleFonts.baskervville(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF6F35A5),
                        fontSize: fontSize)),
              );
            }).toList(),
          ),
        ]),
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

    _prefs?.setString('medium', mediumController.text);
    _prefs?.setString('board', boardController.text);
    _prefs?.setString('standard', standardController.text);
    _prefs?.setBool('isc1Selected', isc1Selected);
    _prefs?.setBool('isc2Selected', isc2Selected);
    _prefs?.setBool('isc3Selected', isc3Selected);
    _prefs?.setBool('isc4Selected', isc4Selected);
    _prefs?.setBool('isc5Selected', isc5Selected);
    _prefs?.setBool('isc6Selected', isc6Selected);
    _prefs?.setBool('isc7Selected', isc7Selected);
    _prefs?.setBool('isc8Selected', isc8Selected);
    _prefs?.setString('subjects', subjectsController.text);
    _prefs?.setString('cdescription', descriptionController.text);
    _prefs?.setString('cstudentsPerBatch', studentsPerBatchController.text);
    _prefs?.setString('cselectedCertificate', cselectedCertificate.toString());
    _prefs?.setString('cselectedBatch', cselectedBatch.toString());
    _prefs?.setString(
        'cselectedAverageResult', selectedAverageResultController.text);
  }

  static Future<void> loadControllerValues() async {
    if (_prefs == null) {
      await init();
    }
    mediumController.text = _prefs?.getString('medium') ?? '';
    boardController.text = _prefs?.getString('board') ?? '';
    standardController.text = _prefs?.getString('standard') ?? '';
    isc1Selected = _prefs?.getBool('isc1Selected') ?? false;
    isc2Selected = _prefs?.getBool('isc2Selected') ?? false;
    isc3Selected = _prefs?.getBool('isc3Selected') ?? false;
    isc4Selected = _prefs?.getBool('isc4Selected') ?? false;
    isc5Selected = _prefs?.getBool('isc5Selected') ?? false;
    isc6Selected = _prefs?.getBool('isc6Selected') ?? false;
    isc7Selected = _prefs?.getBool('isc7Selected') ?? false;
    isc8Selected = _prefs?.getBool('isc8Selected') ?? false;
    subjectsController.text = _prefs?.getString('subjects') ?? '';
    descriptionController.text = _prefs?.getString('cdescription') ?? '';
    studentsPerBatchController.text =
        _prefs?.getString('cstudentsPerBatch') ?? '';
    cselectedCertificate = cCertificate.values.firstWhere(
          (value) => value.toString() == _prefs?.getString('cselectedCertificate'),
      orElse: () => cCertificate.no,
    );
    cselectedBatch = cBatch.values.firstWhere(
          (value) => value.toString() == _prefs?.getString('cselectedBatch'),
      orElse: () => cBatch.no,
    );
    selectedAverageResultController.text =
        _prefs?.getString('cselectedAverageResult') ?? '';
  }
}
