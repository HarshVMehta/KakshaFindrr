import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/routes.dart';

class LoginAsPage extends StatefulWidget{
  @override
  _LoginAsPageState createState() => _LoginAsPageState();
}

class _LoginAsPageState extends State<LoginAsPage> {
  final _formKey = GlobalKey<FormState>();
  final topImage = "assets/main_top.png";
  final teacher = "assets/teacher2.jpg";
  final student = "assets/student3.jpg";
  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType)
    {
      double fontSize = MediaQuery.of(context).size.width * 0.06;
      return Scaffold(
          backgroundColor: Color(0xFFF1E6FF),
          body: SingleChildScrollView(
              child: Form(
                  key: _formKey,
                  child: Column(
                      children: [

                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 3.h,
                            horizontal: 0.h,
                          ),
                        ),
                        /*Container(
                  width: 500,
                  height: 180,
                  // height: MediaQuery.of(context).size.height,
                  child: Stack(
                  alignment: Alignment.center,
                  children: <Widget>[
                  Positioned(
                  top: 0,
                  left: 0,
                  child: Image.asset(
                  topImage,
                  width: 160,
              ),
              ),
              ]
              ),
              ),*/
                        Column(
                            children: [
                              Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Login As!",
                                      style: GoogleFonts.baskervville(
                                        textStyle: TextStyle(
                                          fontSize: 40,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                        vertical: 4.h,
                                        horizontal: 0.h,
                                      ),
                                    ),
                                    Row(
                                        children:[
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                              vertical: 0.h,
                                              horizontal: 1.5.h,
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap: () {
                                              Navigator.pushNamed(context, MyRoutes.logintRoute);
                                            },
                                            child: Container(
                                              width: 160, // Set the width and height to create a square container
                                              height: 160,
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: Color(0xFF907ad6), // Border color
                                                  width: 2.0, // Border width
                                                ),
                                              ),
                                              child: Image.asset(
                                                teacher, // Replace with your image URL
                                                fit: BoxFit.cover, // This property ensures the image covers the square
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                              vertical: 0.h,
                                              horizontal: 2.h,
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap: () {
                                              Navigator.pushNamed(context, MyRoutes.loginsRoute);
                                            },
                                            child: Container(
                                              width: 160, // Set the width and height to create a square container
                                              height: 160,
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: Color(0xFF907ad6), // Border color
                                                  width: 2.0, // Border width
                                                ),// You can set the background color of the square if needed
                                              ),
                                              child: Image.asset(
                                                student,
                                                fit: BoxFit.cover, // This property ensures the image covers the square
                                              ),
                                            ),
                                          )
                                        ]
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                        vertical: 2.h,
                                        horizontal: 0.h,
                                      ),
                                    ),
                                    Row(
                                        children:[
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                              vertical: 0.h,
                                              horizontal: 1.5.h,
                                            ),
                                          ),
                                          ElevatedButton(
                                            onPressed: () {
                                              Navigator.pushNamed(context, MyRoutes.logintRoute);
                                            },
                                            style: TextButton.styleFrom(minimumSize: Size(160, 40),backgroundColor: Color(0xFF907ad6)),
                                            child: Text("Teacher ",
                                              textAlign: TextAlign.center,style:GoogleFonts.baskervville(textStyle:TextStyle(color: Colors.white,fontSize: fontSize,fontWeight: FontWeight.bold)),
                                            ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                              vertical: 5.h,
                                              horizontal: 2.h,
                                            ),
                                          ),
                                          ElevatedButton(
                                            onPressed: () {
                                              Navigator.pushNamed(context, MyRoutes.loginsRoute);
                                            },
                                            style: TextButton.styleFrom(minimumSize: Size(160,40),backgroundColor: Color(0xFF907ad6)),
                                            child: Text("Student ",style:GoogleFonts.baskervville(textStyle:TextStyle(color: Colors.white,fontSize: fontSize,fontWeight: FontWeight.bold)),
                                            ),
                                          )]
                                    ),
                                  ]
                              )
                            ]
                        )
                      ]
                  )
              )
          )
      );
    });
  }
}