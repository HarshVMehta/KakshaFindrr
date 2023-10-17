import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

// enum dCertificate {
//   yes,
//   no,
// }

class Dancepage extends StatefulWidget {
  @override
  _DancepageState createState() => _DancepageState();
}

class _DancepageState extends State<Dancepage> {
  final CollectionReference coachingCollection =
      FirebaseFirestore.instance.collection('approved_classes');

  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      double fontSize = MediaQuery.of(context).size.width * 0.04;
      return Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xFF7b2cbf),
          title: Text(
            'Dance Details',
            style: GoogleFonts.baskervville(
              textStyle: TextStyle(
                color: Colors.white,
                fontSize: fontSize * 1.2,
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
            child: StreamBuilder<QuerySnapshot>(
              stream: coachingCollection
                  .where('Class-type', isEqualTo: 'Classes.Dance')
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return Center(child: CircularProgressIndicator());
                }

                final danceDocs = snapshot.data?.docs;

                return ListView.builder(
                  itemCount: danceDocs?.length,
                  itemBuilder: (context, index) {
                    final danceData =
                        danceDocs?[index].data() as Map<String, dynamic>;

                    return GestureDetector(
                        onTap: () {
                          // Handle card click here
                          // You can navigate to a new page
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DanceDetailsPage(
                                danceData: danceData,
                              ),
                            ),
                          );
                        },
                        child: Container(
                          height: 120,
                          width: 330,
                          padding: EdgeInsets.all(16.0),
                          child: Row(
                            children: [
                              // Image on the left
                              ClipOval(
                                child: Container(
                                  width: 90,
                                  height: 90,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      width: 0.0,
                                      color: Color(0xFF6F35A5),
                                    ),
                                  ),
                                  child: Image.asset(
                                    'assets/dance.png',
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              SizedBox(width: 10.0),

                              // Text and Location icon on the right
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          danceData['Class-name'],
                                          style: GoogleFonts.baskervville(
                                            fontSize: fontSize * 1.2,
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
                                      danceData['Class-Address'],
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
                        ));
                  },
                );
              },
            ),
          ),
        ),
      );
    });
  }
}

class DanceDetailsPage extends StatelessWidget {
  final Map<String, dynamic> danceData;

  DanceDetailsPage({required this.danceData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dance Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Text("Teacher Name: ${coachingData['TeacherUsername']}"),
            Text("Class Name: ${danceData['Class-name']}"),
            Text(
                "Class Address: ${danceData['Class-Address']}, ${danceData['Class2city']}, ${danceData['Class2pincode']}"),
            Text("Dance Type: ${danceData['danceType']}"),
            Text("Teacher Name: ${danceData['Teacher_Name']}"),
            Text("Batch Size: ${danceData['DnumberOfStudents']}"),
            Text("Class Description: ${danceData['dclassDescription']}"),
            Text(
                "Certificate Provided: ${danceData['dselectedCertificate'] == 'dCertificate.yes' ? 'Yes' : 'No'}"),
            Text(
                "Preparation for Exam: ${danceData['dselectedExam'] == 'dExam.yes' ? 'Yes' : 'No'}")

            // Text("Class Address: ${danceData['Class-Address']}"),

            // Add more details as needed
          ],
        ),
      ),
    );
  }
}
