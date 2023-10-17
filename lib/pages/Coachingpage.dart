import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

final pfp = "assets/pfp.jpg";

class Coachingpage extends StatefulWidget {
  @override
  _CoachingpageState createState() => _CoachingpageState();
}

class _CoachingpageState extends State<Coachingpage> {
  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      double fontSize = MediaQuery.of(context).size.width * 0.04;
      return Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xFF7b2cbf),
          title: Text(
            'Coaching Details',
            style: GoogleFonts.baskervville(
              textStyle: TextStyle(
                color: Colors.white,
                fontSize: fontSize*1.2,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        body: Container(
          padding: EdgeInsets.all(12.0),
          child: Card(
            elevation: 10,
            color: Color(0xFFF1E6FF),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
              side: BorderSide(color: Colors.deepPurple, width: 1.2),
            ),
            child: Container(
              height: 120,
              width: 330, // Set the desired width
              padding: EdgeInsets.all(16.0),
              child: Row(
                children: [
                  // Image on the left
                  ClipOval(
                    child: Container(
                      width: 90, // Set the desired width for the image
                      height: 90, // Set the desired height for the image
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: 0.0,
                          color: Color(0xFF6F35A5),
                        ),
                      ),
                      child: Image.asset(
                        'assets/coaching.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(width: 10.0), // Add some horizontal spacing

                  // Text and Location icon on the right
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Coaching Details',
                              style: GoogleFonts.baskervville(
                                fontSize: fontSize*1.2,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            IconButton(
                              icon: Icon(Icons.location_on),
                              onPressed: () {
                                // Handle the location icon button tap here
                              },
                            ),
                          ],
                        ),
                        Text(
                          'Subdetails of the classes go here.',
                          style: GoogleFonts.baskervville(
                            fontSize: fontSize,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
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
