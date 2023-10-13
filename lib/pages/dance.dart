import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum dCertificate { yes, no }

enum dExam { yes, no }

class Dance extends StatefulWidget {
  @override
  _DanceState createState() => _DanceState();
}

TextEditingController danceTypeController = TextEditingController();
TextEditingController dnumberOfStudentsController = TextEditingController();
TextEditingController dclassDescriptionController = TextEditingController();

TextEditingController isd1Controller = TextEditingController();
TextEditingController isd2Controller = TextEditingController();
TextEditingController isd3Controller = TextEditingController();
TextEditingController isd4Controller = TextEditingController();
TextEditingController isd5Controller = TextEditingController();
TextEditingController dselectedCertificateController = TextEditingController();
TextEditingController dselectedExamController = TextEditingController();

bool isd1Selected = false;
bool isd2Selected = false;
bool isd3Selected = false;
bool isd4Selected = false;
bool isd5Selected = false;

dCertificate? dselectedCertificate = dCertificate.yes;
dExam? dselectedExam = dExam.yes;

class _DanceState extends State<Dance> {
  @override
  Widget build(BuildContext context) {
    SharedPreferencesManager.tsaveControllerValues();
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
            controller: dnumberOfStudentsController,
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
            controller: dclassDescriptionController,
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
            Radio<dCertificate>(
              activeColor: Color(0xFF6F35A5),
              value: dCertificate.yes,
              groupValue: dselectedCertificate,
              onChanged: (dCertificate? value) {
                setState(() {
                  dselectedCertificate = value;
                  dselectedCertificateController.text =
                      dselectedCertificate.toString();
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
            Radio<dCertificate>(
              activeColor: Color(0xFF6F35A5),
              value: dCertificate.no,
              groupValue: dselectedCertificate,
              onChanged: (dCertificate? value) {
                setState(() {
                  dselectedCertificate = value;
                  dselectedCertificateController.text =
                      dselectedCertificate.toString();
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
            Radio<dExam>(
              activeColor: Color(0xFF6F35A5),
              value: dExam.yes,
              groupValue: dselectedExam,
              onChanged: (dExam? value) {
                setState(() {
                  dselectedExam = value;
                  dselectedExamController.text = dselectedExam.toString();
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
            Radio<dExam>(
              activeColor: Color(0xFF6F35A5),
              value: dExam.no,
              groupValue: dselectedExam,
              onChanged: (dExam? value) {
                setState(() {
                  dselectedExam = value;
                  dselectedExamController.text = dselectedExam.toString();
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
    SharedPreferencesManager.tsaveControllerValues();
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

    tprefs!.setString('dancetype', danceTypeController.text);
    tprefs!.setString('below5year', isd1Controller.toString());
    tprefs!.setString('5-18year', isd2Controller.toString());
    tprefs!.setString('19-30year', isd3Controller.toString());
    tprefs!.setString('Above30year', isd4Controller.toString());
    tprefs!.setString('NoAgeBar', isd5Controller.toString());
    tprefs?.setString('dancestudentperbatch', dnumberOfStudentsController.text);
    tprefs?.setString('dclassDescription', dclassDescriptionController.text);
    tprefs?.setString('dancecerti', dselectedCertificateController.toString());
    tprefs?.setString('dexam', dselectedExamController.toString());
  }

  static Future<void> tgetControllerValues() async {
    if (tprefs == null) {
      await init();
    }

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
  }
}
