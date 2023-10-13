import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum pCertificate { yes, no }

enum pExam { yes, no }

class Painting extends StatefulWidget {
  @override
  _PaintingState createState() => _PaintingState();
}

TextEditingController paintingTypeController = TextEditingController();
TextEditingController pnumberOfStudentsController = TextEditingController();
TextEditingController pclassDescriptionController = TextEditingController();

TextEditingController isp1Controller = TextEditingController();
TextEditingController isp2Controller = TextEditingController();
TextEditingController isp3Controller = TextEditingController();
TextEditingController isp4Controller = TextEditingController();
TextEditingController isp5Controller = TextEditingController();
TextEditingController pselectedCertificateController = TextEditingController();
TextEditingController pselectedExamController = TextEditingController();

bool isp1Selected = false;
bool isp2Selected = false;
bool isp3Selected = false;
bool isp4Selected = false;
bool isp5Selected = false;

pCertificate? pselectedCertificate = pCertificate.yes;
pExam? pselectedExam = pExam.yes;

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
            controller: pnumberOfStudentsController, // Added line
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
            controller: pclassDescriptionController, // Added line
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
            Radio<pCertificate>(
              activeColor: Color(0xFF6F35A5),
              value: pCertificate.yes,
              groupValue: pselectedCertificate,
              onChanged: (pCertificate? value) {
                setState(() {
                  pselectedCertificate = value;
                  pselectedCertificateController.text =
                      pselectedCertificate.toString(); // Added line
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
            Radio<pCertificate>(
              activeColor: Color(0xFF6F35A5),
              value: pCertificate.no,
              groupValue: pselectedCertificate,
              onChanged: (pCertificate? value) {
                setState(() {
                  pselectedCertificate = value;
                  pselectedCertificateController.text =
                      pselectedCertificate.toString(); // Added line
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
            Radio<pExam>(
              activeColor: Color(0xFF6F35A5),
              value: pExam.yes,
              groupValue: pselectedExam,
              onChanged: (pExam? value) {
                setState(() {
                  pselectedExam = value;
                  pselectedExamController.text =
                      pselectedExam.toString(); // Added line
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
            Radio<pExam>(
              activeColor: Color(0xFF6F35A5),
              value: pExam.no,
              groupValue: pselectedExam,
              onChanged: (pExam? value) {
                setState(() {
                  pselectedExam = value;
                  pselectedExamController.text =
                      pselectedExam.toString(); // Added line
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
  static SharedPreferences? tprefs;

  // Initialize SharedPreferences
  static Future<void> init() async {
    tprefs = await SharedPreferences.getInstance();
  }

  // Store values in SharedPreferences
  static Future<void> tsaveControllerValues() async {
    if (tprefs == null) {
      await init();
    }
    tprefs!.setString('paintingType', paintingTypeController.text);
    tprefs!.setString('pnumberOfStudents', pnumberOfStudentsController.text);
    tprefs!.setString('pclassDescription', pclassDescriptionController.text);
    tprefs!.setString('isp1Selected', isp1Controller.text);
    tprefs!.setString('isp2Selected', isp2Controller.text);
    tprefs!.setString('isp3Selected', isp3Controller.text);
    tprefs!.setString('isp4Selected', isp4Controller.text);
    tprefs!.setString('isp5Selected', isp5Controller.text);
    tprefs!
        .setString('pselectedCertificate', pselectedCertificateController.text);
    tprefs!.setString('pselectedExam', pselectedExamController.text);
  }

  // Retrieve values from SharedPreferences
  static Future<void> tgetControllerValues() async {
    if (tprefs == null) {
      await init();
    }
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
    pselectedCertificateController.text =
        (tprefs!.getString('pselectedCertificate') == 'pCertificate.yes'
            ? pCertificate.yes
            : pCertificate.no) as String;
    pselectedCertificateController.text =
        (tprefs!.getString('pselectedExam') == 'pExam.yes'
            ? pExam.yes
            : pExam.no) as String;
  }
}
