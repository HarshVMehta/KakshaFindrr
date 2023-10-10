import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:classfindr/pages/Karate.dart';
import 'package:classfindr/pages/coaching.dart';
import 'package:classfindr/pages/dance.dart';
import 'package:classfindr/pages/painting.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/routes.dart';
import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;


class TeacherPage extends StatefulWidget{
  @override
  _TeacherPageState createState() => _TeacherPageState();
}
enum Gender { male, female }
enum private {yes , no}
String selectedclass = "None ";

TextEditingController _textController = TextEditingController();
TextEditingController tnameController = TextEditingController();
TextEditingController tlnameController = TextEditingController();
TextEditingController tphoneController = TextEditingController();
Gender? tselectedGender = Gender.male;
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
bool autoFillOffice = false;
private? selectedprivate = private.yes;

class _TeacherPageState extends State<TeacherPage> {

  FilePickerResult? result;
  String? filename;
  PlatformFile? pickedfile;
  bool isLoading=false;
  File? filetodisplay;
  bool filePicked = false;

  void pickFile()async{

    try{
      setState(() {
        isLoading=true;
      });

      result=await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['png','pdf'],
        allowMultiple: false,
      );

      if (result!=null){
        filename=result!.files.first.name;
        pickedfile=result!.files.first;
        filetodisplay=File(pickedfile!.path.toString());

        print('File name $filename');
      }



      setState(() {
        isLoading=false;
      });

    }catch(e){
      print(e);
    }
  }


  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String selectedAverageResult = "Below 60%";

  final pincodePattern = r'^\d{6}$';

  void initState() {
    super.initState();
    thomeAddressController.addListener(() {
      if (autoFillOffice) {
        tclassAddressController.text = thomeAddressController.text;
        tcityController.text = tcity1Controller.text;
        tpincodeController.text = tpincode1Controller.text;
      }
    });
  }

  @override
  void dispose() {
    thomeAddressController.dispose();
    tclassAddressController.dispose();
    tcity1Controller.dispose();
    tcityController.dispose();
    tpincodeController.dispose();
    tpincode1Controller.dispose();
    super.dispose();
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
      builder: (context, Widget ? child) {
        return Theme(data: ThemeData.light().copyWith(
          colorScheme: ColorScheme.light(primary: Color(0xFFb185db),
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

  Future<void> _selectTime(BuildContext context,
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
              data: MediaQuery.of(context).copyWith(
                  alwaysUse24HourFormat: false),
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
  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      double fontSize = MediaQuery
          .of(context)
          .size
          .width * 0.04; // Adjust the multiplier as needed
      return Scaffold(
          appBar: new AppBar(
            backgroundColor: Color(0xFF7b2cbf),
            title: new Text("Teacher", style: GoogleFonts.baskervville(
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
                              leading: const Icon(
                                  Icons.person, color: Color(0xFF6F35A5),
                                  size: 30),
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
                              leading: const Icon(
                                  Icons.person, color: Color(0xFF6F35A5),
                                  size: 35),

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
                                Text('  Gender :', style: GoogleFonts
                                    .baskervville(
                                    fontSize: fontSize,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF6F35A5)
                                ),),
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
                                Text('Male',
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
                                Text('Female',
                                  style: GoogleFonts.baskervville(
                                      color: Color(0xFF6F35A5),
                                      fontSize: fontSize,
                                      fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                            ListTile(
                              leading: const Icon(
                                  Icons.cake, color: Color(0xFF6F35A5),
                                  size: 40),
                              title: TextFormField(
                                onTap: () => _selectDate(context),
                                readOnly: true,
                                controller: TextEditingController(
                                  text: tselectedDate != null
                                      ? "${tselectedDate!.day}/${tselectedDate!
                                      .month}/${tselectedDate!.year}"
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
                                    fontSize: fontSize
                                  ),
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
                              leading: const Icon(
                                  Icons.phone, color: Color(0xFF6F35A5),
                                  size: 40),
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
                                      fontSize: fontSize
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            ListTile(
                              leading: const Icon(
                                  Icons.class_rounded, color: Color(0xFF6F35A5),
                                  size: 40),
                              title: Container(
                                child: TextFormField(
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
                                      fontSize: fontSize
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
                              leading: const Icon(
                                  Icons.home, color: Color(0xFF6F35A5),
                                  size: 40),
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
                                      fontSize: fontSize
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
                              leading: const Icon(
                                  Icons.location_on, color: Color(0xFF6F35A5),
                                  size: 40),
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
                                      fontSize: fontSize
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
                                    if (!RegExp(pincodePattern).hasMatch(
                                        value)) {
                                      return 'Invalid PIN code format. Please enter a 6-digit PIN code.';
                                    }
                                    return null;
                                  },
                                  decoration: InputDecoration(
                                    hintText: "Pincode",
                                    hintStyle: GoogleFonts.baskervville(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w400,
                                      fontSize: fontSize
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            Row(
                                children: <Widget>[
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 0.h,
                                      horizontal: 1.h,
                                    ),
                                  ),
                                  Theme(
                                    data: ThemeData(
                                      unselectedWidgetColor: Color(
                                          0xFF6F35A5), // Change the color here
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
                                  Text('Same as above', style: GoogleFonts
                                      .baskervville(
                                    color: Color(0xFF6F35A5),
                                    fontSize: fontSize,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  ),
                                ]
                            ),
                            ListTile(
                              leading: const Icon(
                                  Icons.home, color: Color(0xFF6F35A5),
                                  size: 40),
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
                                      fontSize: fontSize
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
                              leading: const Icon(
                                  Icons.location_on, color: Color(0xFF6F35A5),
                                  size: 40),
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
                                      fontSize: fontSize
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
                                      fontSize: fontSize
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
                                leading: const Icon(
                                    Icons.home_work, color: Color(0xFF6F35A5),
                                    size: 40),
                                title: Container(
                                  child: Column(
                                      children: [
                                        TextFormField(
                                          keyboardType: TextInputType.number,
                                          validator: (value) {
                                            if (value!.isEmpty) {
                                              return 'Required';
                                            }
                                          },
                                          decoration: InputDecoration(
                                            labelText: 'Number of branches',
                                            labelStyle: GoogleFonts
                                                .baskervville(
                                                color: Color(0xFF6F35A5)),
                                            hintText: "1,2....",
                                            hintStyle: GoogleFonts.baskervville(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w400,
                                              fontSize: fontSize
                                            ),
                                          ),
                                          onChanged: (value) {
                                            setState(() {
                                              tnumberOfBranches =
                                                  int.tryParse(value) ?? 0;
                                            }
                                            );
                                          },
                                        ),
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                            vertical: 0.5.h,
                                            horizontal: 0.h,
                                          ),
                                        ),
                                        Container(
                                          height: tnumberOfBranches * 100,
                                          // Adjust the height as needed
                                          child: SingleChildScrollView(
                                            child: Column(
                                                children: List.generate(
                                                    tnumberOfBranches, (index) {
                                                  return Padding(
                                                    padding: EdgeInsets
                                                        .symmetric(
                                                        vertical: 0.h),
                                                    child: Column(
                                                        children: [
                                                          TextFormField(
                                                            controller: tclass2AddressController,
                                                            validator: (value) {
                                                              if (value!
                                                                  .isEmpty) {
                                                                return 'Address is required';
                                                              }
                                                            },
                                                            decoration: InputDecoration(
                                                              labelText: 'Address for Branch${index +
                                                                  1}',
                                                              labelStyle: GoogleFonts
                                                                  .baskervville(),
                                                            ),
                                                            maxLines: 2,
                                                          ),
                                                          Padding(
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                              vertical: 1.h,
                                                              horizontal: 0.h,
                                                            ),
                                                          ),
                                                          TextFormField(
                                                            controller: tcity2Controller,
                                                            validator: (value) {
                                                              if (value!
                                                                  .isEmpty) {
                                                                return 'City is required';
                                                              }
                                                            },
                                                            decoration: InputDecoration(
                                                              labelText: 'City for Branch ${index +
                                                                  1}',
                                                              labelStyle: GoogleFonts
                                                                  .baskervville(),
                                                            ),
                                                            maxLines: 1,
                                                          ),
                                                          Padding(
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                              vertical: 0.5.h,
                                                              horizontal: 0.h,
                                                            ),
                                                          ),
                                                          TextFormField(
                                                            controller: tpincode2Controller,
                                                            validator: (value) {
                                                              if (value!
                                                                  .isEmpty) {
                                                                return 'Pincode is required';
                                                              }
                                                            },
                                                            decoration: InputDecoration(
                                                              labelText: 'Pincode for Branch ${index +
                                                                  1}',
                                                              labelStyle: GoogleFonts
                                                                  .baskervville(),
                                                            ),
                                                            // controller: _textEditingController,
                                                            maxLines: 1,
                                                          ),
                                                          Padding(
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                              vertical: 0.5.h,
                                                              horizontal: 0.h,
                                                            ),
                                                          ),
                                                        ]),
                                                  );
                                                })
                                            ),
                                          ),
                                        )
                                      ]),

                                )
                            ),
                            Row(
                                children: <Widget>[
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 0.h,
                                      horizontal: 1.h,
                                    ),
                                  ),
                                  Icon(Icons.access_time_filled_outlined,
                                      color: Color(0xFF6F35A5), size: 30),
                                  Text('    Timings :--',
                                    style: GoogleFonts.baskervville(
                                        color: Color(0xFF6F35A5),
                                        fontSize: fontSize,
                                        fontWeight: FontWeight.w900),
                                  ),
                                ]
                            ),
                            SizedBox(height: 0),
                            CheckboxListTile(
                              activeColor: Color(0xFF6F35A5),

                              title: Text(
                                "Morning", style: GoogleFonts.baskervville(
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
                                "Afternoon", style: GoogleFonts.baskervville(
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
                                "Evening", style: GoogleFonts.baskervville(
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
                                "Night", style: GoogleFonts.baskervville(
                                color: Color(0xFF6F35A5),
                                fontSize: fontSize,
                                fontWeight: FontWeight.w600,
                              ),
                              ),
                              value: nightStartTime != null &&
                                  nightEndTime != null,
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
                                        onTap: () =>
                                            _selectTime(
                                                context, morningStartController,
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
                                            onPressed: () =>
                                                _selectTime(context,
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
                                        onTap: () =>
                                            _selectTime(
                                                context, morningStartController,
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
                                            onPressed: () =>
                                                _selectTime(context,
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
                                        onTap: () =>
                                            _selectTime(context,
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
                                            onPressed: () =>
                                                _selectTime(context,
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
                                        onTap: () =>
                                            _selectTime(context,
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
                                            onPressed: () =>
                                                _selectTime(context,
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
                                        onTap: () =>
                                            _selectTime(
                                                context, eveningStartController,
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
                                            onPressed: () =>
                                                _selectTime(context,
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
                                        onTap: () =>
                                            _selectTime(
                                                context, eveningStartController,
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
                                            onPressed: () =>
                                                _selectTime(context,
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
                                        onTap: () =>
                                            _selectTime(
                                                context, nightStartController,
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
                                            onPressed: () =>
                                                _selectTime(context,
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
                                        onTap: () =>
                                            _selectTime(
                                                context, nightStartController,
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
                                            onPressed: () =>
                                                _selectTime(context,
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
                            Row(
                                children: <Widget>[
                                  Text('   Do you take private classes ? ',
                                    style: GoogleFonts.baskervville(
                                      color: Color(0xFF6F35A5),
                                      fontSize: fontSize,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ]
                            ),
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
                            Row(
                                children: <Widget>[
                                  Text('   No. of years of experience  :    ',
                                    style: GoogleFonts.baskervville(
                                        color: Color(0xFF6F35A5),
                                        fontSize: fontSize,
                                        fontWeight: FontWeight.w600),
                                  ),
                                ]
                            ),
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
                                children: <Widget>[
                                  Text(' Types of classes:    ',
                                    style: GoogleFonts.baskervville(
                                        color: Color(0xFF6F35A5),
                                        fontSize: fontSize,
                                        fontWeight: FontWeight.w600),
                                  ),
                                  DropdownButton<String>(
                                    value: selectedclass,
                                    onChanged: (newValue) {
                                      setState(() {
                                        selectedclass = newValue!;
                                      }
                                      );
                                    },
                                    items: <String>[
                                      'None ',
                                      'Coaching ',
                                      'Dance ',
                                      'Karate ',
                                      'Painting ',
                                    ].map<DropdownMenuItem<String>>((
                                        String value) {
                                      return DropdownMenuItem<String>(
                                        value: value,
                                        child: Text(value,
                                            style: GoogleFonts.baskervville(
                                                fontWeight: FontWeight.w500,
                                                fontSize: fontSize,
                                                color: Color(0xFF6F35A5))),
                                      );
                                    }).toList(),
                                  ),
                                ]
                            ),
                            Visibility(
                              visible: selectedclass == 'Dance ',
                              child: Dance(),
                            ),
                            Visibility(
                              visible: selectedclass == 'Coaching ',
                              child: CoachingForm(),
                            ),
                            Visibility(
                              visible: selectedclass == 'Karate ',
                              child: Karate(),
                            ),
                            Visibility(
                              visible: selectedclass == 'Painting ',
                              child: Painting(),
                            ),
                            Padding(padding: EdgeInsets.symmetric(
                              vertical: 0.5.h,
                              horizontal: 0.h,
                            ),
                            ),
                            /*_imageFile != null
                                ? Image.file(_imageFile!)
                                : Text('No image selected'),
                            ElevatedButton(
                              onPressed: _pickImage,
                              child: Text('Pick an Image'),
                            ),
                            ElevatedButton(
                              onPressed: _uploadImage,
                              child: Text('Upload Image to Firebase'),
                            ),*/
                            /*ElevatedButton(
                              onPressed: () {
                                pickDocument();
                              },
                              child: Text('Select Document'),
                            ),*/
                            /*Center(
                              child: isLoading
                                  ? CircularProgressIndicator()
                                  :TextButton(onPressed: (){pickFile();},child:Text('Pick file')),
                            ),*/
                            Center(
                              child: isLoading
                                  ? CircularProgressIndicator()
                                  : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: <Widget>[
                                  Icon(Icons.file_open_rounded), // Icon before text
                                  SizedBox(width: 4),
                                  // Adjust the spacing between icon and text
                                  TextButton(
                                    onPressed: () {
                                      pickFile();
                                    },
                                    child: Text('Upload your class light bill',style: GoogleFonts.baskervville(fontWeight: FontWeight.w900,
                                      fontSize: fontSize,
                                      color: Color(0xFF6F35A5))
                                    )
                                  ),
                                ],
                              ),
                            ),
                            if(pickedfile!=null)
                              SizedBox(
                                  height: 300,width: 400,child:Image.file(filetodisplay!)
                              ),
                            Align(
                              alignment: Alignment.center,
                              child: ElevatedButton(
                              onPressed: () {
                              if (_formKey.currentState!.validate()) {
                              if (pickedfile != null) {
                              Navigator.pushNamed(context, MyRoutes.otpgeneratorRoute2);
                              } else {
                              showDialog(
                              context: context,
                              builder: (context) {
                              return AlertDialog(
                              title: Text('Light Bill Missing',style: GoogleFonts.baskervville(color: Color(0xFF6F35A5),fontWeight: FontWeight.bold)),
                              content: Text('Please upload a light bill of your class address before proceeding.',style: GoogleFonts.baskervville(color: Color(0xFF6F35A5),fontWeight: FontWeight.bold)),
                              actions: <Widget>[
                              TextButton(
                              onPressed: () {
                              Navigator.of(context).pop();
                              },
                              child: Text('OK',style: GoogleFonts.baskervville(color: Color(0xFF6F35A5),fontWeight: FontWeight.bold),),
                              ),
                              ],
                              );
                              },
                              );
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
                            Padding(padding: EdgeInsets.symmetric(
                              vertical: 0.5.h,
                              horizontal: 0.h,
                            ),
                            ),
                          ],
                      )
                      )
                  )
              )
          );
    }
    );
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
    _prefs!.setString('selectedclass', selectedclass);
    _prefs!.setString('tname', tnameController.text);
    _prefs!.setString('tlname', tlnameController.text);
    _prefs!.setString('tphone', tphoneController.text);
    _prefs!.setString('tselectedGender', tselectedGender.toString());
    _prefs!.setString('tselectedDate', tselectedDate?.toIso8601String() ?? "");
    _prefs!.setInt('tnumberOfBranches', tnumberOfBranches);
    _prefs!.setString('thomeAddress', thomeAddressController.text);
    _prefs!.setString('tclassAddress', tclassAddressController.text);
    _prefs!.setString('tcity', tcityController.text);
    _prefs!.setString('tpincode', tpincodeController.text);
    _prefs!.setString('tcity1', tcity1Controller.text);
    _prefs!.setString('tpincode1', tpincode1Controller.text);
    _prefs!.setString('tclass2Address', tclass2AddressController.text);
    _prefs!.setString('tcity2', tcity2Controller.text);
    _prefs!.setString('tpincode2', tpincode2Controller.text);
    _prefs!.setString('morningStart', morningStartController.text);
    _prefs!.setString('morningEnd', morningEndController.text);
    _prefs!.setString('afternoonStart', afternoonStartController.text);
    _prefs!.setString('afternoonEnd', afternoonEndController.text);
    _prefs!.setString('eveningStart', eveningStartController.text);
    _prefs!.setString('eveningEnd', eveningEndController.text);
    _prefs!.setString('nightStart', nightStartController.text);
    _prefs!.setString('nightEnd', nightEndController.text);
    _prefs!.setString('selectedprivate', selectedprivate.toString());
  }

  static Future<void> loadControllerValues() async {
    if (_prefs == null) {
      await init();
    }
    selectedclass = _prefs!.getString('selectedclass') ?? "None";
    tnameController.text = _prefs!.getString('tname') ?? "";
    tlnameController.text = _prefs!.getString('tlname') ?? "";
    tphoneController.text = _prefs!.getString('tphone') ?? "";

    int genderIndex = _prefs!.getInt('tselectedGender') ?? 0;
    tselectedGender = Gender.values[genderIndex];

    String? selectedDateString = _prefs!.getString('tselectedDate');
    tselectedDate = selectedDateString != null
        ? DateTime.tryParse(selectedDateString)
        : null;

    tnumberOfBranches = _prefs!.getInt('tnumberOfBranches') ?? 0;
    thomeAddressController.text = _prefs!.getString('thomeAddress') ?? "";
    tclassAddressController.text = _prefs!.getString('tclassAddress') ?? "";
    tcityController.text = _prefs!.getString('tcity') ?? "";
    tpincodeController.text = _prefs!.getString('tpincode') ?? "";
    tcity1Controller.text = _prefs!.getString('tcity1') ?? "";
    tpincode1Controller.text = _prefs!.getString('tpincode1') ?? "";
    tclass2AddressController.text = _prefs!.getString('tclass2Address') ?? "";
    tcity2Controller.text = _prefs!.getString('tcity2') ?? "";
    tpincode2Controller.text = _prefs!.getString('tpincode2') ?? "";

    morningStartController.text = _prefs!.getString('morningStart') ?? "";
    morningEndController.text = _prefs!.getString('morningEnd') ?? "";
    afternoonStartController.text = _prefs!.getString('afternoonStart') ?? "";
    afternoonEndController.text = _prefs!.getString('afternoonEnd') ?? "";
    eveningStartController.text = _prefs!.getString('eveningStart') ?? "";
    eveningEndController.text = _prefs!.getString('eveningEnd') ?? "";
    nightStartController.text = _prefs!.getString('nightStart') ?? "";
    nightEndController.text = _prefs!.getString('nightEnd') ?? "";
  }
}
