import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

enum Certificate { yes, no }
enum Exam { yes, no }

class Dance extends StatefulWidget {
  @override
  _DanceState createState() => _DanceState();
}

class _DanceState extends State<Dance> {
  TextEditingController danceTypeController = TextEditingController();
  TextEditingController numberOfStudentsController = TextEditingController();
  TextEditingController classDescriptionController = TextEditingController();

  TextEditingController isc1Controller = TextEditingController();
  TextEditingController isc2Controller = TextEditingController();
  TextEditingController isc3Controller = TextEditingController();
  TextEditingController isc4Controller = TextEditingController();
  TextEditingController isc5Controller = TextEditingController();
  TextEditingController selectedCertificateController = TextEditingController();
  TextEditingController selectedExamController = TextEditingController();

  bool isc1Selected = false;
  bool isc2Selected = false;
  bool isc3Selected = false;
  bool isc4Selected = false;
  bool isc5Selected = false;

  Certificate? selectedCertificate = Certificate.yes;
  Exam? selectedExam = Exam.yes;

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
          value: isc1Selected,
          onChanged: (newValue) {
            setState(() {
              isc1Selected = newValue ?? false;
              isc1Controller.text = isc1Selected.toString(); // Added line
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
          value: isc2Selected,
          onChanged: (newValue) {
            setState(() {
              isc2Selected = newValue ?? false;
              isc2Controller.text = isc2Selected.toString(); // Added line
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
          value: isc3Selected,
          onChanged: (newValue) {
            setState(() {
              isc3Selected = newValue ?? false;
              isc3Controller.text = isc3Selected.toString(); // Added line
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
          value: isc4Selected,
          onChanged: (newValue) {
            setState(() {
              isc4Selected = newValue ?? false;
              isc4Controller.text = isc4Selected.toString(); // Added line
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
          value: isc5Selected,
          onChanged: (newValue) {
            setState(() {
              isc5Selected = newValue ?? false;
              isc5Controller.text = isc5Selected.toString(); // Added line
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
          //leading: const Icon(Icons.email,color: Colors.black,size: 40),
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
          //leading: const Icon(Icons.email,color: Colors.black,size: 40),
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
            ]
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
                ' Do you prepare students for exams :',
                style: GoogleFonts.baskervville(
                  fontSize: fontSize,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6F35A5),
                ),
              ),
            ]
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
