import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class Paintingpage extends StatefulWidget {
  @override
  _PaintingpageState createState() => _PaintingpageState();
}

class _PaintingpageState extends State<Paintingpage> {
  final CollectionReference paintCollection =
      FirebaseFirestore.instance.collection('approved_classes');

  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      double fontSize = MediaQuery.of(context).size.width * 0.04;
      return Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xFF7b2cbf),
          title: Text(
            'Painting Details',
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
              stream: paintCollection
                  .where('Class-type', isEqualTo: 'Classes.Painting')
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return Center(child: CircularProgressIndicator());
                }

                final paintDocs = snapshot.data?.docs;

                return ListView.builder(
                  itemCount: paintDocs?.length,
                  itemBuilder: (context, index) {
                    final paintData =
                        paintDocs?[index].data() as Map<String, dynamic>;

                    return GestureDetector(
                        onTap: () {
                          // Handle card click here
                          // You can navigate to a new page
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PaintDetailsPage(
                                paintData: paintData,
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
                                    'assets/paint.png',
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
                                          paintData['Class-name'],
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
                                      paintData['Class-Address'],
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

class PaintDetailsPage extends StatelessWidget {
  final Map<String, dynamic> paintData;

  PaintDetailsPage({required this.paintData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Painting Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Text("Teacher Name: ${coachingData['TeacherUsername']}"),
            Text("Class Name: ${paintData['Class-name']}"),
            Text(
                "Class Address: ${paintData['Class-Address']}, ${paintData['Class2city']}, ${paintData['Class2pincode']}"),
            Text("Dance Type: ${paintData['paintingType']}"),
            Text("Teacher Name: ${paintData['Teacher_Name']}"),
            Text("Batch Size: ${paintData['pnumberOfStudents']}"),
            Text("Class Description: ${paintData['pclassDescription']}"),
            Text(
                "Certificate Provided: ${paintData['pselectedCertificate'] == 'pCertificate.yes' ? 'Yes' : 'No'}"),
            Text(
                "Preparation for Exam: ${paintData['pselectedExam'] == 'pExam.yes' ? 'Yes' : 'No'}")

            // Text("Class Address: ${danceData['Class-Address']}"),

            // Add more details as needed
          ],
        ),
      ),
    );
  }
}
