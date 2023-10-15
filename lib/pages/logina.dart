import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../utils/routes.dart';

class ALoginPage extends StatefulWidget {
  @override
  _ALoginPageState createState() => _ALoginPageState();
}

TextEditingController usernameController = TextEditingController();
late TextEditingController passwordController = TextEditingController();

class _ALoginPageState extends State<ALoginPage> {
  final _formKey = GlobalKey<FormState>();

  bool _obscureText = false;

  void _toggle() {
    setState(() {
      _obscureText = !_obscureText; // Toggle the value
    });
  }

  void dispose() {
    passwordController.dispose();
    super.dispose();
  }

  void initState() {
    super.initState();
    passwordController = TextEditingController();
  }

  Future<void> _signIn() async {
    if (usernameController.text == "adm" && passwordController.text == "000") {
      Navigator.pushReplacementNamed(context, MyRoutes.adminroute);
    } else {
      // Display an error message
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Login Failed'),
            content: Text('Invalid username or password.'),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text('OK'),
              ),
            ],
          );
        },
      );
    }
  }

  final topImage = "assets/main_top.png";

  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      double fontSize = MediaQuery.of(context).size.width * 0.05;
      return Scaffold(
        body: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(children: [
              Container(
                width: double.infinity,
                height: 460,
                // height: MediaQuery.of(context).size.height,
                child: Stack(alignment: Alignment.center, children: <Widget>[
                  Positioned(
                    top: 0,
                    left: 0,
                    child: Image.asset(
                      topImage,
                      width: 160,
                    ),
                  ),
                  Positioned(
                    top: 165,
                    child: Image.asset(
                      "assets/adminlogin.jpg",
                      width: 360,
                      height: 300,
                    ),
                  ),
                ]),
              ),
              Column(children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 0.h,
                    horizontal: 0.h,
                  ),
                ),
                Container(
                  width: 330,
                  child: TextFormField(
                      controller: usernameController,
                      decoration: InputDecoration(
                          labelText: "Username",
                          labelStyle: GoogleFonts.baskervville(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: fontSize),
                          prefixIcon: Icon(
                            Icons.person, // Choose the icon you want
                            color: Color(0xFF6910a8),
                          ),
                          // Set the icon color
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
                              ))),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a username';
                        }
                      }),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 1.h,
                    horizontal: 4.h,
                  ),
                ),
                Container(
                  width: 330,
                  child: TextFormField(
                    controller: passwordController,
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
                        prefixIcon: Icon(
                          Icons.lock, // Choose the icon you want
                          color: Color(0xFF6910a8),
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
                            ))),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 1.h,
                    horizontal: 4.h,
                  ),
                ),
                Hero(
                  tag: "Login",
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        _signIn();
                        //Navigator.pushNamed(context, MyRoutes.homeRoute);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(140, 40),
                      backgroundColor: Color(0xFF8900f2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                            40.0), // Adjust the radius as needed
                      ),
                    ),
                    child: Text("Login",
                        style: GoogleFonts.baskervville(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: fontSize)),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 0.h,
                    horizontal: 1.h,
                  ),
                ),
              ]),
            ]),
          ),
        ),
      );
    });
  }
}

class SharedPreferencesManager {
  static SharedPreferences? _prefs;

  // Initialize shared preferences
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Save controller variables to shared preferences
  static Future<void> saveControllerValues() async {
    if (_prefs == null) {
      await init();
    }
    _prefs!.setString('username', usernameController.text);
  }

  static Future<void> loadControllerValues() async {
    if (_prefs == null) {
      await init();
    }
    usernameController.text = _prefs!.getString('username') ?? '';
  }
}
