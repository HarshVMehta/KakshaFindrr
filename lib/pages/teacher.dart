import 'dart:io';
import 'package:classfindr/pages/usernamet.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:classfindr/pages/Karate.dart';
import 'package:classfindr/pages/coaching.dart';
import 'package:classfindr/pages/dance.dart';
import 'package:classfindr/pages/painting.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sizer/sizer.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/routes.dart';
import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class TeacherPage extends StatefulWidget {
  @override
  _TeacherPageState createState() => _TeacherPageState();
}

enum Gender { male, female }

enum Classes { Coaching, Karate, Painting, Dance }

bool isclassselected = false;

enum private { yes, no }

TextEditingController _textController = TextEditingController();
TextEditingController tnameController = TextEditingController();
TextEditingController tlnameController = TextEditingController();
TextEditingController tphoneController = TextEditingController();
Gender? tselectedGender = Gender.male;
Classes? tselectedclass;
DateTime? tselectedDate;
int tnumberOfBranches = 0;
final TextEditingController thomeAddressController = TextEditingController();
final TextEditingController tclassAddressController = TextEditingController();
final TextEditingController tcityController = TextEditingController();
final TextEditingController tpincodeController = TextEditingController();
final TextEditingController tcity1Controller = TextEditingController();
final TextEditingController tpincode1Controller = TextEditingController();
final TextEditingController tclass2AddressController = TextEditingController();
final TextEditingController tcity2Controller = TextEditingController();
final TextEditingController tpincode2Controller = TextEditingController();
TextEditingController morningStartController = TextEditingController();
TextEditingController morningEndController = TextEditingController();
TextEditingController afternoonStartController = TextEditingController();
TextEditingController afternoonEndController = TextEditingController();
TextEditingController eveningStartController = TextEditingController();
TextEditingController eveningEndController = TextEditingController();
TextEditingController nightStartController = TextEditingController();
TextEditingController nightEndController = TextEditingController();
TextEditingController tclassnameController = TextEditingController();
TextEditingController temailController = TextEditingController();
bool autoFillOffice = false;
private? selectedprivate = private.yes;

String? emailError;
bool isEmailValid(String email) {
  final RegExp emailRegex = RegExp(r'^[\w-]+(\.[\w-]+)*@[\w-]+(\.[\w-]+)+$');
  return emailRegex.hasMatch(email);
}

class _TeacherPageState extends State<TeacherPage> {
  File? file;
  ImagePicker image = ImagePicker();
  var url;
  // FilePickerResult? result;
  // String? filename;
  // PlatformFile? pickedfile;
  // bool isLoading = false;
  // File? filetodisplay;
  // bool filePicked = false;

  // void pickFile() async {
  //   try {
  //     setState(() {
  //       isLoading = true;
  //     });

  //     result = await FilePicker.platform.pickFiles(
  //       type: FileType.custom,
  //       allowedExtensions: ['png', 'pdf'],
  //       allowMultiple: false,
  //     );

  //     if (result != null) {
  //       filename = result!.files.first.name;
  //       pickedfile = result!.files.first;
  //       filetodisplay = File(pickedfile!.path.toString());

  //       print('File name $filename');
  //     }

  //     setState(() {
  //       isLoading = false;
  //     });
  //   } catch (e) {
  //     print(e);
  //   }
  // }

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String selectedAverageResult = "Below 60%";

  final pincodePattern = r'^\d{6}$';

  void initState() {
    super.initState();
    SharedPreferencesManager.tsaveControllerValues();
    thomeAddressController.addListener(() {
      if (autoFillOffice) {
        tclassAddressController.text = thomeAddressController.text;
        tcityController.text = tcity1Controller.text;
        tpincodeController.text = tpincode1Controller.text;
      }
    });
  }

  TimeOfDay? morningStartTime;
  TimeOfDay? morningEndTime;
  TimeOfDay? eveningStartTime;
  TimeOfDay? eveningEndTime;
  TimeOfDay? nightStartTime;
  TimeOfDay? nightEndTime;
  TimeOfDay? afternoonStartTime;
  TimeOfDay? afternoonEndTime;

  Future<void> _selectDate(BuildContext context) async {
    final DateTime picked = (await showDatePicker(
      context: context,
      initialDate: tselectedDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: ColorScheme.light(
              primary: Color(0xFFb185db),
            ),
          ),
          child: child ?? Container(),
        );
      },
    ))!;
    if (picked != null && picked != tselectedDate) {
      setState(() {
        tselectedDate = picked;
      });
    }
  }

  Future<void> getImage() async {
    var img = await image.pickImage(source: ImageSource.gallery);
    setState(() {
      file = File(img!.path);
    });
  }

  Future<void> uploadFile() async {
    try {
      var imageFileReference = FirebaseStorage.instance
          .ref()
          .child("contact_photo")
          .child("${tnameController.text + " " + tlnameController.text}.jpg");
      UploadTask task = imageFileReference.putFile(file!);
      TaskSnapshot snapshot = await task;
      url = await snapshot.ref.getDownloadURL();
      setState(() {
        url = url;
      });
    } catch (e) {
      print(e);
    }
  }

  Future<void> _selectTime(
      BuildContext context,
      TextEditingController startController,
      TextEditingController endController) async {
    final Color clockColor = Color(0xFF6F35A5);

    final TimeOfDay? startTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            primaryColor: clockColor, // Set the clock color
            colorScheme: ColorScheme.light(primary: clockColor),
          ),
          child: MediaQuery(
            data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
            // Display AM/PM
            child: child!,
          ),
        );
      },
    );

    if (startTime != null) {
      final TimeOfDay? endTime = await showTimePicker(
        context: context,
        initialTime: startTime,
        builder: (BuildContext context, Widget? child) {
          return Theme(
            data: ThemeData.light().copyWith(
              primaryColor: clockColor,
              colorScheme: ColorScheme.light(primary: clockColor),
            ),
            child: MediaQuery(
              data:
                  MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
              child: child!,
            ),
          );
        },
      );
      if (endTime != null) {
        setState(() {
          startController.text = startTime.format(context);
          endController.text = endTime.format(context);
        });
      }
    }
  }

  @override
  void dispose() {
    thomeAddressController.dispose();
    tclassAddressController.dispose();
    tcity1Controller.dispose();
    tcityController.dispose();
    tpincodeController.dispose();
    tpincode1Controller.dispose();
    tclass2AddressController.dispose(); // Dispose any other controllers here
    tcity2Controller.dispose(); // Dispose any other controllers here
    tpincode2Controller.dispose(); // Dispose any other controllers here
    morningStartController.dispose(); // Dispose any other controllers here
    morningEndController.dispose(); // Dispose any other controllers here
    afternoonStartController.dispose(); // Dispose any other controllers here
    afternoonEndController.dispose(); // Dispose any other controllers here
    eveningStartController.dispose(); // Dispose any other controllers here
    eveningEndController.dispose(); // Dispose any other controllers here
    nightStartController.dispose(); // Dispose any other controllers here
    nightEndController.dispose(); // Dispose any other controllers here

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      double fontSize = MediaQuery.of(context).size.width *
          0.04; // Adjust the multiplier as needed
      return Scaffold(
          appBar: new AppBar(
            backgroundColor: Color(0xFF7b2cbf),
            title: new Text(
              "Teacher",
              style: GoogleFonts.baskervville(
                  color: Colors.white,
                  fontSize: fontSize,
                  fontWeight: FontWeight.bold),
            ),
          ),
          body: Container(
              color: Colors.white,
              child: SingleChildScrollView(
                  child: Form(
                      key: _formKey,
                      child: Column(
                        children: <Widget>[
                          Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 1.h,
                              horizontal: 0.h,
                            ),
                          ),
                          ListTile(
                            leading: const Icon(Icons.person,
                                color: Color(0xFF6F35A5), size: 30),
                            title: Container(
                              child: TextFormField(
                                controller: tnameController,
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(
                                      RegExp(r'[a-zA-Z]')),
                                  // Allow only alphabetic characters
                                ],
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Firstname is required';
                                  }
                                },
                                decoration: InputDecoration(
                                  hintText: "First Name",
                                  hintStyle: GoogleFonts.baskervville(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400,
                                    fontSize: fontSize,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 0.5.h,
                              horizontal: 0.h,
                            ),
                          ),
                          ListTile(
                            leading: const Icon(Icons.person,
                                color: Color(0xFF6F35A5), size: 35),
                            title: Container(
                              child: TextFormField(
                                controller: tlnameController,
                                keyboardType: TextInputType.name,
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(
                                      RegExp(r'[a-zA-Z]')),
                                  // Allow only alphabetic characters
                                ],
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Lastname is required';
                                  }
                                },
                                decoration: InputDecoration(
                                  hintText: "Last Name",
                                  hintStyle: GoogleFonts.baskervville(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400,
                                    fontSize: fontSize,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Row(
                            children: <Widget>[
                              Text(
                                '  Gender :',
                                style: GoogleFonts.baskervville(
                                    fontSize: fontSize,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF6F35A5)),
                              ),
                              Radio<Gender>(
                                activeColor: Color(0xFF6F35A5),
                                value: Gender.male,
                                groupValue: tselectedGender,
                                onChanged: (Gender? value) {
                                  setState(() {
                                    tselectedGender = value;
                                  });
                                },
                              ),
                              Text(
                                'Male',
                                style: GoogleFonts.baskervville(
                                    color: Color(0xFF6F35A5),
                                    fontSize: fontSize,
                                    fontWeight: FontWeight.w600),
                              ),
                              Radio<Gender>(
                                activeColor: Color(0xFF6F35A5),
                                value: Gender.female,
                                groupValue: tselectedGender,
                                onChanged: (Gender? value) {
                                  setState(() {
                                    tselectedGender = value;
                                  });
                                },
                              ),
                              Text(
                                'Female',
                                style: GoogleFonts.baskervville(
                                    color: Color(0xFF6F35A5),
                                    fontSize: fontSize,
                                    fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                          ListTile(
                            leading: const Icon(Icons.cake,
                                color: Color(0xFF6F35A5), size: 40),
                            title: TextFormField(
                              onTap: () => _selectDate(context),
                              readOnly: true,
                              controller: TextEditingController(
                                text: tselectedDate != null
                                    ? "${tselectedDate!.day}/${tselectedDate!.month}/${tselectedDate!.year}"
                                    : "",
                              ),
                              validator: (value) {
                                if (tselectedDate == null) {
                                  return 'Date of Birth is required.';
                                }
                                return null; // Return null to indicate the input is valid
                              },
                              decoration: InputDecoration(
                                hintText: "Date of Birth",
                                hintStyle: GoogleFonts.baskervville(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400,
                                    fontSize: fontSize),
                                suffixIcon: IconButton(
                                  onPressed: () => _selectDate(context),
                                  icon: Icon(Icons.calendar_month),
                                  color: Color(0xFF6F35A5),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 0.5.h,
                              horizontal: 0.h,
                            ),
                          ),
                          ListTile(
                            leading: const Icon(Icons.phone,
                                color: Color(0xFF6F35A5), size: 40),
                            title: Container(
                              child: TextFormField(
                                maxLength: 10,
                                keyboardType: TextInputType.number,
                                // Set the keyboard type to number
                                inputFormatters: <TextInputFormatter>[
                                  FilteringTextInputFormatter.digitsOnly,
                                  // Allow only digits
                                ],
                                controller: tphoneController,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Mobile number is required';
                                  }
                                  if (value.length != 10) {
                                    return 'Phone number must be exactly \n 10 digits';
                                  }
                                },
                                decoration: InputDecoration(
                                  hintText: "Phone",
                                  hintStyle: GoogleFonts.baskervville(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w400,
                                      fontSize: fontSize),
                                ),
                              ),
                            ),
                          ),
                          ListTile(
                            leading: const Icon(Icons.email,
                                color: Color(0xFF6F35A5), size: 40),
                            title: Container(
                              child: TextFormField(
                                keyboardType: TextInputType
                                    .emailAddress, // Set the keyboard type to email address
                                controller:
                                    temailController, // Use the appropriate controller for email
                                decoration: InputDecoration(
                                  hintText: "E-mail",
                                  hintStyle: GoogleFonts.baskervville(
                                    color: Colors.black,
                                    fontSize: fontSize,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  errorText: emailError,
                                  // Set the error text style to red color
                                ),
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Please enter an email address';
                                  } else if (!isEmailValid(value)) {
                                    return 'Please enter a valid email address';
                                  }
                                  return null; // Return null if the input is valid
                                },
                              ),
                            ),
                          ),
                          ListTile(
                            leading: const Icon(Icons.class_rounded,
                                color: Color(0xFF6F35A5), size: 40),
                            title: Container(
                              child: TextFormField(
                                controller: tclassnameController,
                                keyboardType: TextInputType.text,
                                maxLines: 3,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'ClassName is required';
                                  }
                                },
                                decoration: InputDecoration(
                                  hintText: "Class Name",
                                  hintStyle: GoogleFonts.baskervville(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w400,
                                      fontSize: fontSize),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 0.5.h,
                              horizontal: 0.h,
                            ),
                          ),
                          ListTile(
                            leading: const Icon(Icons.home,
                                color: Color(0xFF6F35A5), size: 40),
                            title: Container(
                              child: TextFormField(
                                controller: thomeAddressController,
                                maxLines: 3,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Address is required';
                                  }
                                },
                                decoration: InputDecoration(
                                  hintText: "Address",
                                  hintStyle: GoogleFonts.baskervville(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w400,
                                      fontSize: fontSize),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 0.5.h,
                              horizontal: 0.h,
                            ),
                          ),
                          ListTile(
                            leading: const Icon(Icons.location_on,
                                color: Color(0xFF6F35A5), size: 40),
                            title: Container(
                              child: TextFormField(
                                controller: tcityController,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'City is required';
                                  }
                                },
                                decoration: InputDecoration(
                                  hintText: "City",
                                  hintStyle: GoogleFonts.baskervville(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w400,
                                      fontSize: fontSize),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 0.5.h,
                              horizontal: 0.h,
                            ),
                          ),
                          ListTile(
                            leading: const Icon(Icons.location_on_outlined,
                                color: Color(0xFF6F35A5), size: 40),
                            title: Container(
                              child: TextFormField(
                                controller: tpincodeController,
                                keyboardType: TextInputType.number,
                                // Set the keyboard type to number
                                inputFormatters: <TextInputFormatter>[
                                  FilteringTextInputFormatter.digitsOnly,
                                  // Allow only digits
                                ],
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Pincode is required';
                                  }
                                  if (!RegExp(pincodePattern).hasMatch(value)) {
                                    return 'Invalid PIN code format. Please enter a 6-digit PIN code.';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  hintText: "Pincode",
                                  hintStyle: GoogleFonts.baskervville(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w400,
                                      fontSize: fontSize),
                                ),
                              ),
                            ),
                          ),
                          Row(children: <Widget>[
                            Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: 0.h,
                                horizontal: 1.h,
                              ),
                            ),
                            Theme(
                              data: ThemeData(
                                unselectedWidgetColor:
                                    Color(0xFF6F35A5), // Change the color here
                              ),
                              child: Checkbox(
                                activeColor: Color(0xFF6F35A5),
                                value: autoFillOffice,
                                onChanged: (newValue) {
                                  setState(() {
                                    autoFillOffice = newValue!;
                                    if (autoFillOffice) {
                                      tclassAddressController.text =
                                          thomeAddressController.text;
                                      tcity1Controller.text =
                                          tcityController.text;
                                      tpincode1Controller.text =
                                          tpincodeController.text;
                                    } else {
                                      tclassAddressController.clear();
                                      tcity1Controller.clear();
                                      tpincode1Controller.clear();
                                    }
                                  });
                                },
                              ),
                            ),
                            Text(
                              'Same as above',
                              style: GoogleFonts.baskervville(
                                color: Color(0xFF6F35A5),
                                fontSize: fontSize,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ]),
                          ListTile(
                            leading: const Icon(Icons.home,
                                color: Color(0xFF6F35A5), size: 40),
                            title: Container(
                              child: TextFormField(
                                controller: tclassAddressController,
                                maxLines: 3,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Address is required';
                                  }
                                },
                                decoration: InputDecoration(
                                  hintText: "Class Address",
                                  hintStyle: GoogleFonts.baskervville(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w400,
                                      fontSize: fontSize),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 0.5.h,
                              horizontal: 0.h,
                            ),
                          ),
                          ListTile(
                            leading: const Icon(Icons.location_on,
                                color: Color(0xFF6F35A5), size: 40),
                            title: Container(
                              child: TextFormField(
                                controller: tcity1Controller,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'City is required';
                                  }
                                },
                                decoration: InputDecoration(
                                  hintText: "City",
                                  hintStyle: GoogleFonts.baskervville(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w400,
                                      fontSize: fontSize),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 0.5.h,
                              horizontal: 0.h,
                            ),
                          ),
                          ListTile(
                            leading: const Icon(Icons.location_on_outlined,
                                color: Color(0xFF6F35A5), size: 40),
                            title: Container(
                              child: TextFormField(
                                controller: tpincode1Controller,
                                keyboardType: TextInputType.number,
                                inputFormatters: <TextInputFormatter>[
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Pincode is required';
                                  }
                                },
                                decoration: InputDecoration(
                                  hintText: "Pincode",
                                  hintStyle: GoogleFonts.baskervville(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w400,
                                      fontSize: fontSize),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 0.5.h,
                              horizontal: 0.h,
                            ),
                          ),
                          // ListTile(
                          //     leading: const Icon(Icons.home_work,
                          //         color: Color(0xFF6F35A5), size: 40),
                          //     title: Container(
                          //       child: Column(children: [
                          //         TextFormField(
                          //           keyboardType: TextInputType.number,
                          //           validator: (value) {
                          //             if (value!.isEmpty) {
                          //               return 'Required';
                          //             }
                          //           },
                          //           decoration: InputDecoration(
                          //             labelText: 'Number of branches',
                          //             labelStyle: GoogleFonts.baskervville(
                          //                 color: Color(0xFF6F35A5)),
                          //             hintText: "1,2....",
                          //             hintStyle: GoogleFonts.baskervville(
                          //                 color: Colors.black,
                          //                 fontWeight: FontWeight.w400,
                          //                 fontSize: fontSize),
                          //           ),
                          //           onChanged: (value) {
                          //             setState(() {
                          //               tnumberOfBranches =
                          //                   int.tryParse(value) ?? 0;
                          //             });
                          //           },
                          //         ),
                          //         Padding(
                          //           padding: EdgeInsets.symmetric(
                          //             vertical: 0.5.h,
                          //             horizontal: 0.h,
                          //           ),
                          //         ),
                          //     //     Container(
                          //       height: tnumberOfBranches * 100,
                          //       // Adjust the height as needed
                          //       child: SingleChildScrollView(
                          //         child: Column(
                          //             children: List.generate(
                          //                 tnumberOfBranches, (index) {
                          //           return Padding(
                          //             padding: EdgeInsets.symmetric(
                          //                 vertical: 0.h),
                          //             child: Column(children: [
                          //               TextFormField(
                          //                 controller:
                          //                     tclass2AddressController,
                          //                 validator: (value) {
                          //                   if (value!.isEmpty) {
                          //                     return 'Address is required';
                          //                   }
                          //                 },
                          //                 decoration: InputDecoration(
                          //                   labelText:
                          //                       'Address for Branch${index + 1}',
                          //                   labelStyle:
                          //                       GoogleFonts.baskervville(),
                          //                 ),
                          //                 maxLines: 2,
                          //               ),
                          //               Padding(
                          //                 padding: EdgeInsets.symmetric(
                          //                   vertical: 1.h,
                          //                   horizontal: 0.h,
                          //                 ),
                          //               ),
                          //               TextFormField(
                          //                 controller: tcity2Controller,
                          //                 validator: (value) {
                          //                   if (value!.isEmpty) {
                          //                     return 'City is required';
                          //                   }
                          //                 },
                          //                 decoration: InputDecoration(
                          //                   labelText:
                          //                       'City for Branch ${index + 1}',
                          //                   labelStyle:
                          //                       GoogleFonts.baskervville(),
                          //                 ),
                          //                 maxLines: 1,
                          //               ),
                          //               Padding(
                          //                 padding: EdgeInsets.symmetric(
                          //                   vertical: 0.5.h,
                          //                   horizontal: 0.h,
                          //                 ),
                          //               ),
                          //               TextFormField(
                          //                 controller: tpincode2Controller,
                          //                 validator: (value) {
                          //                   if (value!.isEmpty) {
                          //                     return 'Pincode is required';
                          //                   }
                          //                 },
                          //                 decoration: InputDecoration(
                          //                   labelText:
                          //                       'Pincode for Branch ${index + 1}',
                          //                   labelStyle:
                          //                       GoogleFonts.baskervville(),
                          //                 ),
                          //                 // controller: _textEditingController,
                          //                 maxLines: 1,
                          //               ),
                          //               Padding(
                          //                 padding: EdgeInsets.symmetric(
                          //                   vertical: 0.5.h,
                          //                   horizontal: 0.h,
                          //                 ),
                          //               ),
                          //             ]),
                          //           );
                          //         })),
                          //       ),
                          //     )
                          //   ]),
                          // )),
                          Row(children: <Widget>[
                            Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: 0.h,
                                horizontal: 1.h,
                              ),
                            ),
                            Icon(Icons.access_time_filled_outlined,
                                color: Color(0xFF6F35A5), size: 30),
                            Text(
                              '    Timings :--',
                              style: GoogleFonts.baskervville(
                                  color: Color(0xFF6F35A5),
                                  fontSize: fontSize,
                                  fontWeight: FontWeight.w900),
                            ),
                          ]),
                          SizedBox(height: 0),
                          CheckboxListTile(
                            activeColor: Color(0xFF6F35A5),
                            title: Text(
                              "Morning",
                              style: GoogleFonts.baskervville(
                                color: Color(0xFF6F35A5),
                                fontSize: fontSize,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            value: morningStartTime != null &&
                                morningEndTime != null,
                            onChanged: (value) {
                              setState(() {
                                if (value!) {
                                  morningStartTime = TimeOfDay.now();
                                  morningEndTime = TimeOfDay.now();
                                  morningStartController.text =
                                      morningStartTime!.format(context);
                                  morningEndController.text =
                                      morningEndTime!.format(context);
                                } else {
                                  morningStartTime = null;
                                  morningEndTime = null;
                                  morningStartController.text = '';
                                  morningEndController.text = '';
                                }
                              });
                            },
                          ),
                          SizedBox(height: 0),
                          CheckboxListTile(
                            activeColor: Color(0xFF6F35A5),
                            title: Text(
                              "Afternoon",
                              style: GoogleFonts.baskervville(
                                color: Color(0xFF6F35A5),
                                fontSize: fontSize,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            value: afternoonStartTime != null &&
                                afternoonEndTime != null,
                            onChanged: (value) {
                              setState(() {
                                if (value!) {
                                  afternoonStartTime = TimeOfDay.now();
                                  afternoonEndTime = TimeOfDay.now();
                                  afternoonStartController.text =
                                      afternoonStartTime!.format(context);
                                  afternoonEndController.text =
                                      afternoonEndTime!.format(context);
                                } else {
                                  afternoonStartTime = null;
                                  afternoonEndTime = null;
                                  afternoonStartController.text = '';
                                  afternoonEndController.text = '';
                                }
                              });
                            },
                          ),
                          CheckboxListTile(
                            activeColor: Color(0xFF6F35A5),
                            title: Text(
                              "Evening",
                              style: GoogleFonts.baskervville(
                                color: Color(0xFF6F35A5),
                                fontSize: fontSize,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            value: eveningStartTime != null &&
                                eveningEndTime != null,
                            onChanged: (value) {
                              setState(() {
                                if (value!) {
                                  eveningStartTime = TimeOfDay.now();
                                  eveningEndTime = TimeOfDay.now();
                                  eveningStartController.text =
                                      eveningStartTime!.format(context);
                                  eveningEndController.text =
                                      eveningEndTime!.format(context);
                                } else {
                                  eveningStartTime = null;
                                  eveningEndTime = null;
                                  eveningStartController.text = '';
                                  eveningEndController.text = '';
                                }
                              });
                            },
                          ),
                          CheckboxListTile(
                            activeColor: Color(0xFF6F35A5),
                            title: Text(
                              "Night",
                              style: GoogleFonts.baskervville(
                                color: Color(0xFF6F35A5),
                                fontSize: fontSize,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            value:
                                nightStartTime != null && nightEndTime != null,
                            onChanged: (value) {
                              setState(() {
                                if (value!) {
                                  nightStartTime = TimeOfDay.now();
                                  nightEndTime = TimeOfDay.now();
                                  nightStartController.text =
                                      nightStartTime!.format(context);
                                  nightEndController.text =
                                      nightEndTime!.format(context);
                                } else {
                                  nightStartTime = null;
                                  nightEndTime = null;
                                  nightStartController.text = '';
                                  nightEndController.text = '';
                                }
                              });
                            },
                          ),
                          if (morningStartTime != null &&
                              morningEndTime != null)
                            ListTile(
                              title: Row(
                                children: [
                                  Text(
                                    "Morning:",
                                    style: TextStyle(
                                      color: Color(0xFF6F35A5),
                                      fontWeight: FontWeight.w600,
                                      fontSize: fontSize,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Container(
                                    width: 110, // Adjust the width as needed
                                    child: TextField(
                                      onTap: () => _selectTime(
                                          context,
                                          morningStartController,
                                          morningEndController),
                                      controller: morningStartController,
                                      decoration: InputDecoration(
                                        hintText: "Start",
                                        hintStyle: GoogleFonts.baskervville(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w400,
                                          fontSize: fontSize,
                                        ),
                                        suffixIcon: IconButton(
                                          onPressed: () => _selectTime(
                                              context,
                                              morningStartController,
                                              morningEndController),
                                          icon: Icon(Icons.access_time),
                                          color: Color(0xFF6F35A5),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Container(
                                    width: 110, // Adjust the width as needed
                                    child: TextField(
                                      onTap: () => _selectTime(
                                          context,
                                          morningStartController,
                                          morningEndController),
                                      controller: morningEndController,
                                      decoration: InputDecoration(
                                        hintText: "End",
                                        hintStyle: GoogleFonts.baskervville(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w400,
                                          fontSize: fontSize,
                                        ),
                                        suffixIcon: IconButton(
                                          onPressed: () => _selectTime(
                                              context,
                                              morningStartController,
                                              morningEndController),
                                          icon: Icon(Icons.access_time),
                                          color: Color(0xFF6F35A5),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          if (afternoonStartTime != null &&
                              afternoonEndTime != null)
                            ListTile(
                              title: Row(
                                children: [
                                  Text(
                                    "Afternoon:",
                                    style: TextStyle(
                                      color: Color(0xFF6F35A5),
                                      fontWeight: FontWeight.w600,
                                      fontSize: fontSize,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Container(
                                    width: 100, // Adjust the width as needed
                                    child: TextField(
                                      onTap: () => _selectTime(
                                          context,
                                          afternoonStartController,
                                          afternoonEndController),
                                      controller: afternoonStartController,
                                      decoration: InputDecoration(
                                        hintText: "Start",
                                        hintStyle: GoogleFonts.baskervville(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w400,
                                          fontSize: fontSize,
                                        ),
                                        suffixIcon: IconButton(
                                          onPressed: () => _selectTime(
                                              context,
                                              afternoonStartController,
                                              afternoonEndController),
                                          icon: Icon(Icons.access_time),
                                          color: Color(0xFF6F35A5),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Container(
                                    width: 110, // Adjust the width as needed
                                    child: TextField(
                                      onTap: () => _selectTime(
                                          context,
                                          afternoonStartController,
                                          afternoonEndController),
                                      controller: afternoonEndController,
                                      decoration: InputDecoration(
                                        hintText: "End",
                                        hintStyle: GoogleFonts.baskervville(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w400,
                                          fontSize: fontSize,
                                        ),
                                        suffixIcon: IconButton(
                                          onPressed: () => _selectTime(
                                              context,
                                              afternoonStartController,
                                              afternoonEndController),
                                          icon: Icon(Icons.access_time),
                                          color: Color(0xFF6F35A5),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          if (eveningStartTime != null &&
                              eveningEndTime != null)
                            ListTile(
                              title: Row(
                                children: [
                                  Text(
                                    "Evening:",
                                    style: TextStyle(
                                      color: Color(0xFF6F35A5),
                                      fontWeight: FontWeight.w600,
                                      fontSize: fontSize,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Container(
                                    width: 110, // Adjust the width as needed
                                    child: TextField(
                                      onTap: () => _selectTime(
                                          context,
                                          eveningStartController,
                                          eveningEndController),
                                      controller: eveningStartController,
                                      decoration: InputDecoration(
                                        hintText: "Start",
                                        hintStyle: GoogleFonts.baskervville(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w400,
                                          fontSize: fontSize,
                                        ),
                                        suffixIcon: IconButton(
                                          onPressed: () => _selectTime(
                                              context,
                                              eveningStartController,
                                              eveningEndController),
                                          icon: Icon(Icons.access_time),
                                          color: Color(0xFF6F35A5),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Container(
                                    width: 110, // Adjust the width as needed
                                    child: TextField(
                                      onTap: () => _selectTime(
                                          context,
                                          eveningStartController,
                                          eveningEndController),
                                      controller: eveningEndController,
                                      decoration: InputDecoration(
                                        hintText: "End",
                                        hintStyle: GoogleFonts.baskervville(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w400,
                                          fontSize: fontSize,
                                        ),
                                        suffixIcon: IconButton(
                                          onPressed: () => _selectTime(
                                              context,
                                              eveningStartController,
                                              eveningEndController),
                                          icon: Icon(Icons.access_time),
                                          color: Color(0xFF6F35A5),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          if (nightStartTime != null && nightEndTime != null)
                            ListTile(
                              title: Row(
                                children: [
                                  Text(
                                    "Night:",
                                    style: TextStyle(
                                      color: Color(0xFF6F35A5),
                                      fontWeight: FontWeight.w600,
                                      fontSize: fontSize,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  // Add spacing between "Morning:" and "Start"
                                  Container(
                                    width: 110, // Adjust the width as needed
                                    child: TextField(
                                      onTap: () => _selectTime(
                                          context,
                                          nightStartController,
                                          nightEndController),
                                      controller: nightStartController,
                                      decoration: InputDecoration(
                                        hintText: "Start",
                                        hintStyle: GoogleFonts.baskervville(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w400,
                                          fontSize: fontSize,
                                        ),
                                        suffixIcon: IconButton(
                                          onPressed: () => _selectTime(
                                              context,
                                              nightStartController,
                                              nightEndController),
                                          icon: Icon(Icons.access_time),
                                          color: Color(0xFF6F35A5),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  // Add spacing between "Start" and "End"
                                  Container(
                                    width: 110, // Adjust the width as needed
                                    child: TextField(
                                      onTap: () => _selectTime(
                                          context,
                                          nightStartController,
                                          nightEndController),
                                      controller: nightEndController,
                                      decoration: InputDecoration(
                                        hintText: "End",
                                        hintStyle: GoogleFonts.baskervville(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w400,
                                          fontSize: fontSize,
                                        ),
                                        suffixIcon: IconButton(
                                          onPressed: () => _selectTime(
                                              context,
                                              nightStartController,
                                              nightEndController),
                                          icon: Icon(Icons.access_time),
                                          color: Color(0xFF6F35A5),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 1.h,
                              horizontal: 0.h,
                            ),
                          ),
                          Row(children: <Widget>[
                            Text(
                              '   Do you take private classes ? ',
                              style: GoogleFonts.baskervville(
                                color: Color(0xFF6F35A5),
                                fontSize: fontSize,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ]),
                          Row(
                            children: <Widget>[
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  vertical: 0.h,
                                  horizontal: 4.h,
                                ),
                              ),
                              Radio<private>(
                                activeColor: Color(0xFF6F35A5),
                                value: private.yes,
                                groupValue: selectedprivate,
                                onChanged: (private? value) {
                                  setState(() {
                                    selectedprivate = value;
                                  });
                                },
                              ),
                              Text(
                                'YES',
                                style: GoogleFonts.baskervville(
                                  color: Color(0xFF6F35A5),
                                  fontSize: fontSize,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  vertical: 0.h,
                                  horizontal: 5.h,
                                ),
                              ),
                              Radio<private>(
                                activeColor: Color(0xFF6F35A5),
                                value: private.no,
                                groupValue: selectedprivate,
                                onChanged: (private? value) {
                                  setState(() {
                                    selectedprivate = value;
                                  });
                                },
                              ),
                              Text(
                                'NO',
                                style: GoogleFonts.baskervville(
                                  color: Color(0xFF6F35A5),
                                  fontSize: fontSize,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Row(children: <Widget>[
                            Text(
                              '   No. of years of experience  :    ',
                              style: GoogleFonts.baskervville(
                                  color: Color(0xFF6F35A5),
                                  fontSize: fontSize,
                                  fontWeight: FontWeight.w600),
                            ),
                          ]),
                          ListTile(
                            title: Container(
                              child: TextFormField(
                                keyboardType: TextInputType.number,
                                inputFormatters: <TextInputFormatter>[
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Required';
                                  }
                                },
                                decoration: InputDecoration(
                                  hintText: "1 , 2 .....",
                                  hintStyle: GoogleFonts.baskervville(
                                    color: Colors.grey,
                                    fontSize: fontSize,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  vertical: 0.h,
                                  horizontal: 1.h,
                                ),
                              ),
                              Text(
                                'Classes :',
                                style: GoogleFonts.baskervville(
                                  fontSize: fontSize,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF6F35A5),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  vertical: 0.h,
                                  horizontal: 1.h,
                                ),
                              ),
                              Row(
                                children: [
                                  Radio<Classes>(
                                    activeColor: Color(0xFF6F35A5),
                                    value: Classes.Coaching,
                                    groupValue: tselectedclass,
                                    onChanged: (Classes? value) {
                                      setState(() {
                                        tselectedclass = value;
                                        isclassselected = true;
                                      });
                                    },
                                  ),
                                  Text(
                                    'Coaching',
                                    style: GoogleFonts.baskervville(
                                      color: Color(0xFF6F35A5),
                                      fontSize: fontSize,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Radio<Classes>(
                                    activeColor: Color(0xFF6F35A5),
                                    value: Classes.Karate,
                                    groupValue: tselectedclass,
                                    onChanged: (Classes? value) {
                                      setState(() {
                                        tselectedclass = value;
                                        isclassselected = true;
                                      });
                                    },
                                  ),
                                  Text(
                                    'Karate',
                                    style: GoogleFonts.baskervville(
                                      color: Color(0xFF6F35A5),
                                      fontSize: fontSize,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Row(children: [
                            Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: 0.h,
                                horizontal: 4.7.h,
                              ),
                            ),
                            Radio<Classes>(
                              activeColor: Color(0xFF6F35A5),
                              value: Classes.Painting,
                              groupValue: tselectedclass,
                              onChanged: (Classes? value) {
                                setState(() {
                                  tselectedclass = value;
                                  isclassselected = true;
                                });
                              },
                            ),
                            Text(
                              'Painting',
                              style: GoogleFonts.baskervville(
                                color: Color(0xFF6F35A5),
                                fontSize: fontSize,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: 0.h,
                                horizontal: 0.3.h,
                              ),
                            ),
                            Radio<Classes>(
                              activeColor: Color(0xFF6F35A5),
                              value: Classes.Dance,
                              groupValue: tselectedclass,
                              onChanged: (Classes? value) {
                                setState(() {
                                  tselectedclass = value;
                                  isclassselected = true;
                                });
                              },
                            ),
                            Text(
                              'Dance',
                              style: GoogleFonts.baskervville(
                                color: Color(0xFF6F35A5),
                                fontSize: fontSize,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ]),
                          Visibility(
                            visible: tselectedclass == Classes.Dance,
                            child: Dance(),
                          ),
                          Visibility(
                            visible: tselectedclass == Classes.Coaching,
                            child:
                                CoachingForm(), // Display the fields when 'Coaching' is selected
                          ),
                          Visibility(
                            visible: tselectedclass == Classes.Karate,
                            child:
                                Karate(), // Display the fields when 'Coaching' is selected
                          ),
                          Visibility(
                            visible: tselectedclass == Classes.Painting,
                            child:
                                Painting(), // Display the fields when 'Coaching' is selected
                          ),
                          file != null
                              ? Image.file(file!)
                              : Text('No image selected'),
                          ElevatedButton(
                            onPressed: () {
                              SharedPreferencesManager.tsaveControllerValues();
                              getImage();
                            },
                            child: Text('Pick an Image'),
                            style: ElevatedButton.styleFrom(
                              minimumSize: Size(130, 50),
                              backgroundColor: Color(0xFF6F35A5),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 0.5.h,
                              horizontal: 0.h,
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              SharedPreferencesManager.tsaveControllerValues();
                              uploadFile();
                            },
                            child: Text('Upload Image to Firebase'),
                            style: ElevatedButton.styleFrom(
                              minimumSize: Size(130, 50),
                              backgroundColor: Color(0xFF6F35A5),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 0.5.h,
                              horizontal: 0.h,
                            ),
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: ElevatedButton(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  if (file != null && isclassselected) {
                                    SharedPreferencesManager
                                        .tsaveControllerValues();
                                    Navigator.pushReplacementNamed(
                                        context, MyRoutes.usernametRoute);
                                  } else {
                                    if (file == null) {
                                      // Show an error message if the file is not a PDF or not selected.
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                              'Please upload a valid PDF file for the light bill.'),
                                        ),
                                      );
                                    } else {
                                      // Show a message to inform the user that a class is required.
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                              'Please select a class before proceeding.'),
                                        ),
                                      );
                                    }
                                  }
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                minimumSize: Size(130, 50),
                                backgroundColor: Color(0xFF6F35A5),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                              ),
                              child: Text(
                                'Next',
                                style: GoogleFonts.baskervville(
                                  color: Colors.white,
                                  fontSize: fontSize,
                                  // Adjust your fontSize as needed
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 0.5.h,
                              horizontal: 0.h,
                            ),
                          ),
                        ],
                      )))));
    });
  }
}

class SharedPreferencesManager {
  static SharedPreferences? tprefs;

  // Initialize shared preferences
  static Future<void> init() async {
    tprefs = await SharedPreferences.getInstance();
  }

  // Save controller variables to shared preferences
  static Future<void> tsaveControllerValues() async {
    if (tprefs == null) {
      await init();
    }

    tprefs!.setString('tname', tnameController.text);
    tprefs!.setString('tlname', tlnameController.text);
    tprefs!.setString('teachergender', tselectedGender.toString());
    tprefs!.setString('teacherclass', tselectedclass.toString());
    tprefs!.setString('tbirthdate', tselectedDate.toString());
    tprefs!.setString('tphone', tphoneController.text);
    tprefs!.setString('temail', temailController.text);
    tprefs!.setString('tclassname', tclassnameController.text);
    tprefs!.setString('thomeaddress', thomeAddressController.text);
    tprefs!.setString('tcity', tcityController.text);
    tprefs!.setString('tpincode', tpincodeController.text);
    tprefs!.setString('selectedclass', tselectedclass.toString());
    tprefs!.setString('classaddress', tclassAddressController.text);
    tprefs!.setString('classcity', tcity1Controller.text);
    tprefs!.setString('classpincode', tpincode1Controller.text);
    // tprefs!.setInt('tnumberOfBranches', tnumberOfBranches);
    // tprefs!.setString('classaddress2', tclass2AddressController.text);
    // tprefs!.setString('classcity2', tcity2Controller.text);
    // tprefs!.setString('classpincode2', tpincode2Controller.text);
    tprefs!.setString(
        'morningtime', morningStartController.text + morningEndController.text);
    tprefs!.setString('afternoontime',
        afternoonStartController.text + afternoonEndController.text);
    tprefs!.setString(
        'eveningtime', eveningStartController.text + eveningEndController.text);
    tprefs!.setString(
        'nighttime', nightStartController.text + nightEndController.text);
    tprefs!.setString('selectedprivate', selectedprivate.toString());
  }

  static Future<void> tgetControllerValues() async {
    if (tprefs == null) {
      await init();
    }

    tnameController.text = tprefs!.getString('tname') ?? '';
    tlnameController.text = tprefs!.getString('tlname') ?? '';
    tselectedGender = tprefs!.getString('tselectedGender') == 'Gender.male'
        ? Gender.male
        : Gender.female;
    tselectedclass = (tprefs!.getString('selectedclass') ?? '') as Classes?;
    if (tselectedclass == 'Dance') {
      tselectedclass = Classes.Dance;
    } else if (tselectedclass == 'Coaching') {
      tselectedclass = Classes.Coaching;
    } else if (tselectedclass == 'Painting') {
      tselectedclass = Classes.Painting;
    } else if (tselectedclass == 'Karate') {
      tselectedclass = Classes.Karate;
    }
    tselectedDate = DateTime.tryParse(tprefs!.getString('tbirthdate') ?? '');
    tphoneController.text = tprefs!.getString('tphone') ?? '';
    temailController.text = tprefs!.getString('temail') ?? '';
    tclassnameController.text = tprefs!.getString('tclassname') ?? '';
    thomeAddressController.text = tprefs!.getString('thomeaddress') ?? '';
    tcityController.text = tprefs!.getString('tcity') ?? '';
    tpincodeController.text = tprefs!.getString('tpincode') ?? '';
    tclassAddressController.text = tprefs!.getString('classaddress') ?? '';
    tcity1Controller.text = tprefs!.getString('classcity') ?? '';
    tpincode1Controller.text = tprefs!.getString('classpincode') ?? '';
    // tnumberOfBranches =
    //     tprefs!.getInt('tnumberOfBranches') ?? 0; // Provide a default value
    // tclass2AddressController.text = tprefs!.getString('classaddress2') ?? '';
    // tcity2Controller.text = tprefs!.getString('classcity2') ?? '';
    // tpincode2Controller.text = tprefs!.getString('classpincode2') ?? '';
    morningStartController.text = tprefs!.getString('morningtime') ?? '';
    morningEndController.text = tprefs!.getString('morningtime') ?? '';
    afternoonStartController.text = tprefs!.getString('afternoontime') ?? '';
    afternoonEndController.text = tprefs!.getString('afternoontime') ?? '';
    eveningStartController.text = tprefs!.getString('eveningtime') ?? '';
    eveningEndController.text = tprefs!.getString('eveningtime') ?? '';
    nightStartController.text = tprefs!.getString('nighttime') ?? '';
    nightEndController.text = tprefs!.getString('nighttime') ?? '';
    selectedprivate = tprefs!.getString('selectedprivate') == 'private.yes'
        ? private.yes
        : private.no;
  }
}
