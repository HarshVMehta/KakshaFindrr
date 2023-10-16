/*
import 'package:classfindr/utils/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class forgotno extends StatefulWidget {
  @override
  _forgotnoState createState() => _forgotnoState();
}

class _forgotnoState extends State<forgotno> {
  final back = "assets/forgotpwd.png";
  final _formKey = GlobalKey<FormState>();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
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

  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      double fontSize = MediaQuery.of(context).size.width * 0.05;
      return Scaffold(
          body: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 5.h,
                        horizontal: 0.h,
                      ),
                    ),
                    Positioned(
                      top: 0,
                      left: 10,
                      child: Image.asset(
                        back,
                        width: 320,
                      ),
                    ),
                    Container(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Forget Password',
                                  style: Theme.of(context)
                                      .textTheme
                                      .headline3
                                      ?.copyWith(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold)),
                              Text(
                                '\nEnter you e-mail and new password ',
                                style: Theme.of(context)
                                    .textTheme
                                    .headline5
                                    ?.copyWith(color: Colors.black),
                              ),
                            ])),
                    ListTile(
                      leading:
                      const Icon(Icons.phone, color: Color(0xFF6F35A5), size: 40),
                      title: Container(
                        child: TextFormField(
                          keyboardType: TextInputType.number, // Set the keyboard type to email address
                          controller:
                          phoneController,
                          maxLength: 10,
                          inputFormatters: <TextInputFormatter>[
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Mobile number is required';
                            }
                            if (value.length != 10) {
                              return 'Phone number must be exactly 10 digits';
                            }
                          },// Use the appropriate controller for email
                          decoration: InputDecoration(
                            hintText: "Phone ",
                            hintStyle: GoogleFonts.baskervville(
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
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
                                )),
                          ),

                        ),
                      ),
                    ),
                    ListTile(
                        leading:
                        const Icon(Icons.lock, color: Color(0xFF6F35A5), size: 40),
                        title: Container(
                            child: TextFormField(
                              controller: passwordController,
                              obscureText: _obscureText,
                              textInputAction: TextInputAction.done,
                              decoration: InputDecoration(
                                hintText: "Password",
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscureText ? Icons.visibility_off : Icons.visibility,
                                  ),
                                  onPressed: _toggle,
                                ),
                                hintStyle: GoogleFonts.baskervville(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400,
                                    fontSize: fontSize),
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
                                    )),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter a password';
                                } else if (!isPasswordValid(value)) {
                                  return 'Password must be at least 8 characters long \n and contain at least one letter and one number';
                                }
                                return null; // Return null if the input is valid
                              },
                            ))),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            Navigator.pushNamed(context, MyRoutes.loginRoute);
                          }
                        },
                        style: TextButton.styleFrom(
                            minimumSize: Size(60, 40),
                            backgroundColor: Color(0xFF907ad6)),
                        child: Text(
                          "  Next   ",
                          style: GoogleFonts.baskervville(
                              textStyle: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ),
                  ],
                ),
              )));
    });
  }
}

bool isPasswordValid(String password) {
  // Define a regular expression pattern for password validation
  // Password must contain at least one letter, one number, and be at least 8 characters long.
  final RegExp passwordRegex = RegExp(r'^(?=.*[A-Za-z])(?=.*\d).{8,}$');

  // Use the RegExp's 'hasMatch' method to check if the password is valid
  return passwordRegex.hasMatch(password);
}
*/

import 'package:classfindr/utils/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ForgotNo extends StatefulWidget {
  @override
  _ForgotNoState createState() => _ForgotNoState();
}

class _ForgotNoState extends State<ForgotNo> {
  final back = "assets/forgotpwd.png";
  final _formKey = GlobalKey<FormState>();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool _obscureText = false;

  void _toggle() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  void dispose() {
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      double fontSize = MediaQuery.of(context).size.width * 0.05;
      return Scaffold(
        body: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 5.h,
                    horizontal: 0.h,
                  ),
                ),
                Positioned(
                  top: 0,
                  left: 10,
                  child: Image.asset(
                    back,
                    width: 320,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Forget Password',
                        style: Theme.of(context).textTheme.headline3?.copyWith(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '\nEnter your phone number and new password ',
                        style: Theme.of(context)
                            .textTheme
                            .headline5
                            ?.copyWith(color: Colors.black),
                      ),
                    ],
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.phone,
                      color: Color(0xFF6F35A5), size: 40),
                  title: Container(
                    child: TextFormField(
                      keyboardType: TextInputType.number,
                      controller: phoneController,
                      maxLength: 10,
                      inputFormatters: <TextInputFormatter>[
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Mobile number is required';
                        }
                        if (value.length != 10) {
                          return 'Phone number must be exactly 10 digits';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: "Phone ",
                        hintStyle: GoogleFonts.baskervville(
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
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
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.lock,
                      color: Color(0xFF6F35A5), size: 40),
                  title: Container(
                    child: TextFormField(
                      controller: passwordController,
                      obscureText: _obscureText,
                      textInputAction: TextInputAction.done,
                      decoration: InputDecoration(
                        hintText: "Password",
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscureText
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: _toggle,
                        ),
                        hintStyle: GoogleFonts.baskervville(
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                          fontSize: fontSize,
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
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a password';
                        } else if (!isPasswordValid(value)) {
                          return 'Password must be at least 8 characters long and contain at least one letter and one number';
                        }
                        return null;
                      },
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomRight,
                  child: ElevatedButton(
                    onPressed: () async {

                      if (_formKey.currentState!.validate()) {
                        try {
                          final phone = phoneController.text.trim();

                          await FirebaseAuth.instance.verifyPhoneNumber(
                            phoneNumber: '+91$phone',
                            verificationCompleted: (PhoneAuthCredential credential) {},
                            verificationFailed: (FirebaseAuthException e) {
                              print('Error: $e');
                            },
                            codeSent: (String verificationId, int? resendToken) {
                              // Store the verification ID somewhere
                              // You can send this ID to the user via SMS or another method
                              // For example, you can store it in a state variable
                              // and use it to verify the code later
                              print('Verification ID: $verificationId');
                              showModalBottomSheet(context: context, builder:(BuildContext context) {
                                return Container(
                                  height: 200,
                                    child: VerifyCodeScreen(
                                  verificationId: verificationId,
                                  phone: phone,
                                  newPassword: passwordController.text,
                                )
                                );
                              }
                              );
                            },
                            codeAutoRetrievalTimeout: (String verificationId) {
                              // Auto-retrieval timeout callback (optional)
                              // This is called if the SMS code is not automatically detected
                              // You can handle this scenario or leave it empty
                            },
                          );
                        } catch (e) {
                          print('Error: $e');
                        }
                      }
                    },
                    style: TextButton.styleFrom(
                      minimumSize: Size(60, 40),
                      backgroundColor: Color(0xFF907ad6),
                    ),
                    child: Text(
                      "  Reset Password   ",
                      style: GoogleFonts.baskervville(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}

bool isPasswordValid(String password) {
  final RegExp passwordRegex = RegExp(r'^(?=.*[A-Za-z])(?=.*\d).{8,}$');
  return passwordRegex.hasMatch(password);
}

class VerifyCodeScreen extends StatefulWidget {
  final String verificationId;
  final String phone;
  final String newPassword;

  VerifyCodeScreen({
    required this.verificationId,
    required this.phone,
    required this.newPassword,
  });

  @override
  _VerifyCodeScreenState createState() => _VerifyCodeScreenState();
}

class _VerifyCodeScreenState extends State<VerifyCodeScreen> {
  final _codeController = TextEditingController();

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF1E6FF),
      body:SingleChildScrollView(
        child: Center(
          child: Column(

          children: [
            SizedBox(height: 70.0),
            Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
            Text(' Enter the verification code\n sent to ',style: GoogleFonts.baskervville(fontSize: 35,fontWeight: FontWeight.w900),),
              SizedBox(height: 10.0),

            Text('${widget.phone}',style: GoogleFonts.notoSerif(fontWeight: FontWeight.bold,fontSize: 18),),
            SizedBox(height: 30.0),
            SizedBox(
              width: 200.0,
              child: TextFormField(
                controller: _codeController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: 'Verification Code',
                  hintStyle: GoogleFonts.baskervville(fontWeight: FontWeight.w900,fontSize: 17,color: Color(0xFF6F35A5)),
                    filled: true, // Set to true to fill the background
                    fillColor: Colors.white,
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
                        )
                    )
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the verification code';
                  }
                  return null;
                },
              ),
            ),
            SizedBox(height: 30.0),
            ElevatedButton(
              onPressed: () async {
                try {
                  final credential = PhoneAuthProvider.credential(
                    verificationId: widget.verificationId,
                    smsCode: _codeController.text,
                  );
                  await FirebaseAuth.instance.signInWithCredential(credential);
                  final User? user = FirebaseAuth.instance.currentUser;
                  if (user != null) {
                    await user.updatePassword(widget.newPassword);
                  }
                  print('Password reset successful');
                  Navigator.pushNamed(context, MyRoutes.loginsRoute);
                } catch (e) {
                  print('Error: $e');
                }
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(200,50),
                backgroundColor: Color(0xFF6F35A5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30.0),),),
              child: Text('Verify and Reset Password',style: GoogleFonts.baskervville(fontWeight: FontWeight.w900,fontSize: 17),),
            ),
          ],
        ),
          ]
          )
      ),
      )
    );
  }
}
