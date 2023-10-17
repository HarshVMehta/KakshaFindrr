import 'package:classfindr/utils/routes.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

final pfp = "assets/pfp.jpg";

class Coachingpage extends StatefulWidget {
  @override
  _CoachingpageState createState() => _CoachingpageState();
}

class _CoachingpageState extends State<Coachingpage> {
  final CollectionReference coachingCollection =
      FirebaseFirestore.instance.collection('approved_classes');
  // final Query coachingQuery = coachingCollection.where('Class-type', isEqualTo: 'Classes.Coaching');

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
                  .where('Class-type', isEqualTo: 'Classes.Coaching')
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return Center(child: CircularProgressIndicator());
                }

                final coachingDocs = snapshot.data?.docs;

                return ListView.builder(
                  itemCount: coachingDocs?.length,
                  itemBuilder: (context, index) {
                    final coachingData =
                        coachingDocs?[index].data() as Map<String, dynamic>;

                    return GestureDetector(
                        onTap: () {
                          // Handle card click here
                          // You can navigate to a new page
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CoachingDetailsPage(
                                coachingData: coachingData,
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
                                    'assets/coaching.png',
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
                                          coachingData['Class-name'],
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
                                      coachingData['Class-Address'],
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

class CoachingDetailsPage extends StatelessWidget {
  final Map<String, dynamic> coachingData;

  CoachingDetailsPage({required this.coachingData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Coaching Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Text("Teacher Name: ${coachingData['TeacherUsername']}"),
            Text("Class Name: ${coachingData['Class-name']}"),
            Text("Class Address: ${coachingData['Class-Address']}"),
            Text(
                "City:${coachingData['Class-city'] ?? "Teacher hasnt entered"}"),
            Text(
                "Pincode:${coachingData['Class-pincode'] ?? "Teacher hasnt entered"}"),
            Text(
                "Medium: ${coachingData['Cmedium'] ?? "Teacher hasn't entered"}"),
            Text(
                "Board: ${coachingData['Cboard'] ?? "Teacher hasn't entered"}"),
            Text(
                "Subject: ${coachingData['CSubject'] ?? "Teacher hasn't entered"}"),

            Text(
                "Description:${coachingData['CDescription'] ?? "Teacher hasnt entered"}"),
            Text(
                "Number of students per batch:${coachingData['Cstudentperbatch'] ?? "Teacher hasnt entered"}"),
            Text(
                "Morning-batch:${coachingData['Morning-Batch'] ?? "Morning Batch Not Available"}"),
            Text(
                "Noon-batch:${coachingData['Noon-Batch'] ?? "Noon Batch Not Available"}"),
            Text(
                "Evening-batch:${coachingData['Evening-Batch'] ?? "Evening Batch Not Available"}"),
            Text(
                "Night-batch:${coachingData['Night-Batch'] ?? "Night Batch Not Available"}"),

            Text(
                "Does-it provide certificate?:${coachingData['Cselectedcertificate'] == 'cCertificate.yes' ? 'Yes' : 'No'}"),
            Text(
                "Does-it has seperate girl's batch?:${coachingData['Cselectedbatch'] == 'cBatch.yes' ? 'Yes' : 'No'}"),
            Text(
                "Average Result of Class-:${coachingData['Cselectedavgresult'] ?? "Teacher hasn't mentioned"}"),
          ],
        ),
      ),
    );
  }
}
