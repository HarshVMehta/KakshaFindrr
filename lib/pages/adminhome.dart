import 'package:classfindr/pages/logint.dart';
import 'package:classfindr/pages/usernamet.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:classfindr/pages/teacher.dart';
import 'package:classfindr/pages/Karate.dart';
import 'package:classfindr/pages/dance.dart';
import 'package:classfindr/pages/coaching.dart';
import 'package:classfindr/pages/painting.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: AdminPage(),
    );
  }
}

class AdminPage extends StatelessWidget {
  final CollectionReference requestsCollection =
  FirebaseFirestore.instance.collection('class_registration_requests');
  final CollectionReference approvedCollection =
  FirebaseFirestore.instance.collection('approved_classes');
  CollectionReference teachers =
  FirebaseFirestore.instance.collection("teachers_data");
  final userData = {
    "TeacherUsername": "T" + tusernameController.text,
    "Password": passwordController.text,
    "Teacher_Name": tnameController.text + " " + tlnameController.text,
    "temail": temailController.text,
    "T-BOD": tselectedDate.toString(),
    "t-Gender": tselectedGender.toString(),
    "Home-Addr": thomeAddressController.text,
    "Home-city": tcityController.text,
    "Home-pincode": tpincodeController.text,
    "Class-name": tclassnameController.text,
    "Class-type": tselectedclass.toString(),
  };

  final classdata = {
    "TeacherUsername": "T" + tusernameController.text,
    "Teacher_Name": tnameController.text + " " + tlnameController.text,
    "Class-name": tclassnameController.text,
    "Class-type": tselectedclass.toString(),
    "Class-Address": tclassAddressController.text,
    "Class-city": tcity1Controller.text,
    "Class-pincode": tpincode1Controller.text,
    "Class2Address": tclass2AddressController.text,
    "Class2city": tcity2Controller.text,
    "Class2pincode": tpincode2Controller.text,
    "Morning-Batch": morningStartController.text,
    "Noon-Batch": afternoonStartController.text,
    "Evening-Batch": eveningStartController.text,
    "Night-Batch": nightStartController.text,
    //dance
    "danceType": danceTypeController.text,
    "DBelow5year": isd1Selected,
    "D5-18year": isd2Selected,
    "D19-30year": isd3Selected,
    "DAbove30year": isd4Selected,
    "DNoAgeBar": isd5Selected,
    'DnumberOfStudents': dnumberOfStudentsController.text,
    'dclassDescription': dclassDescriptionController.text,
    'dselectedCertificate': dselectedCertificate.toString(),
    'dselectedExam': dselectedExam.toString(),
    //coaching
    "Cmedium": cmediumController.text,
    "Cboard": cboardController.text,
    "CPreschool": isc1Selected,
    "C1-4": isc2Selected,
    "C5-8": isc3Selected,
    "C9-10": isc4Selected,
    "C11-12(sci)": isc5Selected,
    "C11-12(comm)": isc6Selected,
    "C11-12(arts)": isc7Selected,
    "Cothers": isc8Selected,
    "CSubject": csubjectsController.text,
    "CDescription": cdescriptionController.text,
    "Cselectedcertificate": cselectedCertificate.toString(),
    "Cselectedbatch": cselectedBatch.toString(),
    "Cstudentperbatch": cstudentsPerBatchController.text,
    "Cselectedavgresult": cselectedAverageResultController.text,
    //karate
    "karatetype": karateTypeController.text,
    "kbelow5year": isk1Selected,
    "k5-18year": isk2Selected,
    "k19-30year": isk3Selected,
    "above30year": isk4Selected,
    "knoagebar": isk5Selected,
    "knumberofstudent": knumberOfStudentsController.text,
    "kclassdescription": kclassDescriptionController.text,
    "kselectedcertificate": kselectedCertificate.toString(),
    "kselectedExam": kselectedExam.toString(),
    //painting
    "paintingtype": paintingTypeController.text,
    "pnumberofstudents": pnumberOfStudentsController.text,
    "pclassdescription": pclassDescriptionController.text,
    "pbelow5year": isp1Selected,
    "p5-18year": isp2Selected,
    "p19-30year": isp3Selected,
    "pabove30year": isp4Selected,
    "pnoagebar": isp5Selected,
    "pselectedcertificate": pselectedCertificate.toString(),
    "pselectedexam": pselectedExam.toString(),
  };
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF7b2cbf),
        title: Text('Admin Panel',
          style: GoogleFonts.baskervville(
        textStyle: TextStyle(
        color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: requestsCollection.snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return CircularProgressIndicator();
          }

          final requests = snapshot.data?.docs;

          if (requests!.isEmpty) {
            return Center(child: Text('No pending requests.'));
          }

          return ListView.builder(
            itemCount: requests.length,
            itemBuilder: (context, index) {
              final request = requests[index];
              final requestData = request.data() as Map<String, dynamic>;

              return ListTile(
                title: Text('Class Registration Request'),
                subtitle: Text('Request ID: ${request.id}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(Icons.check),
                      onPressed: () {
                        approveRequest(userData, request);
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.close),
                      onPressed: () {
                        rejectRequest(request);
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  void approveRequest(
      Map<String, dynamic> requestData, QueryDocumentSnapshot request) {
    teachers.doc("T" + tusernameController.text).set(requestData);
    approvedCollection.doc("T" + tusernameController.text).set(classdata);

    // Delete the request from the 'class_registration_requests' collection
    request.reference.delete();
  }

  void rejectRequest(QueryDocumentSnapshot request) {
    // Delete the request from the 'class_registration_requests' collection
    request.reference.delete();
  }
}

class SharedPreferencesManager {
  static SharedPreferences? tprefs;

  // Initialize shared preferences
  static Future<void> init() async {
    tprefs = await SharedPreferences.getInstance();
  }

  static Future<void> tgetControllerValues() async {
    if (tprefs == null) {
      await init();
    }
    tusernameController.text = tprefs!.getString('tusername') ?? '';
    tnameController.text = tprefs!.getString('tname') ?? '';
    tlnameController.text = tprefs!.getString('tlname') ?? '';
    tselectedGender = tprefs!.getString('tselectedGender') == 'Gender.male'
        ? Gender.male
        : Gender.female;
    String? selectedClassString = tprefs!.getString('selectedclass');
    if (selectedClassString != null) {
      switch (selectedClassString) {
        case 'Classes.Coaching':
          tselectedclass = Classes.Coaching;
          break;
        case 'Classes.Karate':
          tselectedclass = Classes.Karate;
          break;
        case 'Classes.Painting':
          tselectedclass = Classes.Painting;
          break;
        case 'Classes.Dance':
          tselectedclass = Classes.Dance;
          break;
        default:
        // Handle the case where the stored string doesn't match any enum value.
          break;
      }
    }

    tselectedDate = DateTime.tryParse(tprefs!.getString('tbirthdate') ?? '');
    tphoneController.text = tprefs!.getString('tphone') ?? '';
    temailController.text = tprefs!.getString('temail') ?? '';
    tclassnameController.text = tprefs!.getString('tclassname') ?? '';
    thomeAddressController.text = tprefs!.getString('thomeaddress') ?? '';
    tcityController.text = tprefs!.getString('tcity') ?? '';
    tpincodeController.text = tprefs!.getString('tpincode') ?? '';
    /*tselectedclass = tprefs!.getString('selectedclass') ?? '';*/
    tclassAddressController.text = tprefs!.getString('classaddress') ?? '';
    tcity1Controller.text = tprefs!.getString('classcity') ?? '';
    tpincode1Controller.text = tprefs!.getString('classpincode') ?? '';
    tnumberOfBranches =
        tprefs!.getInt('tnumberOfBranches') ?? 0; // Provide a default value
    tclass2AddressController.text = tprefs!.getString('classaddress2') ?? '';
    tcity2Controller.text = tprefs!.getString('classcity2') ?? '';
    tpincode2Controller.text = tprefs!.getString('classpincode2') ?? '';
    morningStartController.text = tprefs!.getString('morningtime') ?? '';
    afternoonStartController.text = tprefs!.getString('afternoontime') ?? '';
    eveningStartController.text = tprefs!.getString('eveningtime') ?? '';
    nightStartController.text = tprefs!.getString('nighttime') ?? '';
    selectedprivate = tprefs!.getString('selectedprivate') == 'private.yes'
        ? private.yes
        : private.no;

//coaching
    cmediumController.text = tprefs?.getString('medium') ?? '';
    cboardController.text = tprefs?.getString('board') ?? '';
    isc1Controller.text = tprefs?.getString('preschool') ?? '';
    isc2Controller.text = tprefs?.getString('1-4') ?? '';
    isc3Controller.text = tprefs?.getString('5-8') ?? '';
    isc4Controller.text = tprefs?.getString('9-10') ?? '';
    isc5Controller.text = tprefs?.getString('11-12(sci)') ?? '';
    isc6Controller.text = tprefs?.getString('11-12(comm)') ?? '';
    isc7Controller.text = tprefs?.getString('11-12(arts)') ?? '';
    isc8Controller.text = tprefs?.getString('others') ?? '';
    csubjectsController.text = tprefs?.getString('subjectstaught') ?? '';
    cdescriptionController.text =
        tprefs?.getString('coachingdescription') ?? '';
    cselectedCertificate =
    tprefs?.getString('coachingcerti') == 'cCertificate.yes'
        ? cCertificate.yes
        : cCertificate.no;
    cselectedBatch = tprefs?.getString('coachinggirlbatch') == 'cBatch.yes'
        ? cBatch.yes
        : cBatch.no;
    cstudentsPerBatchController.text =
        tprefs?.getString('coachingstudentperbatch') ?? '';
    cselectedAverageResultController.text =
        tprefs?.getString('coachingavgresult') ?? '';

//karate
    karateTypeController.text = tprefs!.getString('karateType') ?? '';
    isk1Controller.text = tprefs!.getString('kBelow5year') ?? '';
    isk2Controller.text = tprefs!.getString('k5-18year') ?? '';
    isk3Controller.text = tprefs!.getString('k19-30year') ?? '';
    isk4Controller.text = tprefs!.getString('kAbove30years') ?? '';
    isk5Controller.text = tprefs!.getString('kNoAgeBar') ?? '';
    knumberOfStudentsController.text =
        tprefs!.getString('knumberOfStudents') ?? '';
    kclassDescriptionController.text =
        tprefs!.getString('kclassDescription') ?? '';
    kselectedCertificate =
    tprefs!.getString('karatecerti') == 'kCertificate.yes'
        ? kCertificate.yes
        : kCertificate.no;
    kselectedExam =
    tprefs!.getString('kExam') == 'kExam.yes' ? kExam.yes : kExam.no;

//dance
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

//painting
    paintingTypeController.text = tprefs!.getString('paintingType') ?? '';
    pnumberOfStudentsController.text =
        tprefs!.getString('pnumberOfStudents') ?? '';
    pclassDescriptionController.text =
        tprefs!.getString('pclassDescription') ?? '';
    isp1Controller.text = tprefs!.getString('pbelow5year') ?? '';
    isp2Controller.text = tprefs!.getString('p5-18year') ?? '';
    isp3Controller.text = tprefs!.getString('p19-30year') ?? '';
    isp4Controller.text = tprefs!.getString('pabove30year') ?? '';
    isp5Controller.text = tprefs!.getString('pnoagebar') ?? '';
    pselectedCertificate =
    tprefs!.getString('pselectedCertificate') == 'pCertificate.yes'
        ? pCertificate.yes
        : pCertificate.no;
    pselectedExam = tprefs!.getString('pselectedExam') == 'pExam.yes'
        ? pExam.yes
        : pExam.no;
  }
}