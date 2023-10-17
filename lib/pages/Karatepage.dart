import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class Karatepage extends StatefulWidget {
  @override
  _KaratepageState createState() => _KaratepageState();
}

class _KaratepageState extends State<Karatepage> {
  final CollectionReference coachingCollection =
      FirebaseFirestore.instance.collection('approved_classes');

  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      double fontSize = MediaQuery.of(context).size.width * 0.04;
      return Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xFF7b2cbf),
          title: Text(
            'Karate Details',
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
                  .where('Class-type', isEqualTo: 'Classes.Karate')
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return Center(child: CircularProgressIndicator());
                }

                final karateDocs = snapshot.data?.docs;

                return ListView.builder(
                  itemCount: karateDocs?.length,
                  itemBuilder: (context, index) {
                    final karateData =
                        karateDocs?[index].data() as Map<String, dynamic>;

                    return GestureDetector(
                        onTap: () {
                          // Handle card click here
                          // You can navigate to a new page
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => KarateDetailsPage(
                                karateData: karateData,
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
                                    'assets/karate.png',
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
                                          karateData['Class-name'],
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
                                      karateData['Class-Address'],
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

class KarateDetailsPage extends StatelessWidget {
  final Map<String, dynamic> karateData;

  KarateDetailsPage({required this.karateData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Karate Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Text("Teacher Name: ${coachingData['TeacherUsername']}"),
            Text("Class Name: ${karateData['Class-name']}"),
            Text(
                "Class Address: ${karateData['Class-Address']}, ${karateData['Class2city']}, ${karateData['Class2pincode']}"),
            Text("Dance Type: ${karateData['karateType']}"),
            Text("Teacher Name: ${karateData['Teacher_Name']}"),
            Text("Batch Size: ${karateData['knumberOfStudents']}"),
            Text("Class Description: ${karateData['kclassDescription']}"),
            Text(
                "Certificate Provided: ${karateData['kselectedCertificate'] == 'kCertificate.yes' ? 'Yes' : 'No'}"),
            Text(
                "Preparation for Exam: ${karateData['kselectedExam'] == 'kExam.yes' ? 'Yes' : 'No'}")

            // Text("Class Address: ${danceData['Class-Address']}"),

            // Add more details as needed
          ],
        ),
      ),
    );
  }
}
