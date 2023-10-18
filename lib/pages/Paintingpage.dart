import 'package:carousel_slider/carousel_slider.dart';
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
                fontSize: fontSize*1.2,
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
                                    'assets/painting.jpg',
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              SizedBox(width: 10.0), // Text and Location icon on the right
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          paintData['Class-name'],
                                          maxLines: 3,
                                          style: GoogleFonts.baskervville(
                                            fontSize: fontSize,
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
                                      maxLines: 3,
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
    return Sizer(builder: (context, orientation, deviceType)
    {
      double fontSize = MediaQuery
          .of(context)
          .size
          .width * 0.04;
      return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Color(0xFF7b2cbf),
            title: Text(
              'Details',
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
    decoration: BoxDecoration(
    image: DecorationImage(
    image: AssetImage("assets/bg1.jpg"),
    opacity: 0.8, // Replace with your image path
    fit: BoxFit.cover, // You can adjust this based on your image's aspect ratio
    ),
    ),
    child:Padding(
        padding: const EdgeInsets.all(19.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
      Padding(
      padding: EdgeInsets.symmetric(
      vertical: 1.5.h,
        horizontal: 0.h,
      ),
    ),
          CarouselSlider(
            items: [
              //1st Image of Slider
              Container(
                margin: EdgeInsets.all(6.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5.0),
                  image: DecorationImage(
                    image: NetworkImage(
                        "https://secureservercdn.net/192.169.220.223/c7a.83f.myftpupload.com/wp-content/uploads/2014/01/art_painting_classes_for_teens.jpg"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.all(6.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.0),
                  image: DecorationImage(
                    image: NetworkImage(
                        "https://i.pinimg.com/originals/df/b9/41/dfb94146c675941961f24f65a60e19cd.jpg"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.all(6.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.0),
                  image: DecorationImage(
                    image: NetworkImage(
                        "https://lh3.googleusercontent.com/-jaJIgU7_GNs/WIKRCvYAFUI/AAAAAAAAKIQ/FvKgoiyHiNY/s640/blogger-image-510769532.jpg"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              Container(
                margin: EdgeInsets.all(6.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.0),
                  image: DecorationImage(
                    image: NetworkImage(
                        "https://media.timeout.com/images/103592433/image.jpg%22"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),




            ],
            options: CarouselOptions(
              height: 230.0,
              enlargeCenterPage: true,
              autoPlay: true,
              aspectRatio: 15 / 9,
              autoPlayCurve: Curves.fastOutSlowIn,
              enableInfiniteScroll: true,
              autoPlayAnimationDuration: Duration(milliseconds: 800),
              viewportFraction: 0.8,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              vertical: 0.5.h,
              horizontal: 0.h,
            ),
          ),
          Container(
            width: double.infinity, // Make sure the container takes up the full width.
            alignment: Alignment.center, // Center the child within the container.
            child:Text("${paintData['Class-name']}",
                style: GoogleFonts.baskervville(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: fontSize*1.8
                )
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              vertical: 0.5.h,
              horizontal: 0.h,
            ),
          ),
          Container(
              height: 300,
              width: 370,

                child: Card(elevation: 10,
                    color: Color(0xFFF1E6FF),
                    shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    side: BorderSide(color: Colors.deepPurple, width: 1.2),
                    ),
                  child:SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                      Padding(
                          padding: EdgeInsets.symmetric(
                          vertical: 1.5.h,
                          horizontal: 2.h,
                          ),
                          ),
                                                //Text("Teacher Name: ${coachingData['TeacherUsername']}"),
                                Text("\t\tClass Name: ${paintData['Class-name']}",
                                    style: GoogleFonts.baskervville(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: fontSize*1.1
                                    )
                                ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 0.5.h,
                            horizontal: 0.h,
                          ),
                        ),
                                Text("\t\tClass Address: ${paintData['Class-Address']}, ${paintData['Class2city']}",
                                    maxLines: 2,
                                    style: GoogleFonts.baskervville(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: fontSize*1.1
                                    )
                                ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 0.5.h,
                            horizontal: 0.h,
                          ),
                        ),
                        Text(
                          " \t\t${paintData['Class2pincode']}",
                          style: GoogleFonts.notoSerif(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: fontSize,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 0.5.h,
                            horizontal: 0.h,
                          ),
                        ),

                        Text("\t\tDance Type: ${paintData['paintingType']}",
                            style: GoogleFonts.baskervville(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: fontSize*1.1
                            )
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 0.5.h,
                            horizontal: 0.h,
                          ),
                        ),
                                Text("\t\tTeacher Name: ${paintData['Teacher_Name']}",
                                    style: GoogleFonts.baskervville(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: fontSize*1.1
                                    )
                                ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 0.5.h,
                            horizontal: 0.h,
                          ),
                        ),
                                Text("\t\tBatch Size: ${paintData['pnumberOfStudents']}",
                                    style: GoogleFonts.baskervville(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: fontSize*1.1
                                    )
                                ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 0.5.h,
                            horizontal: 0.h,
                          ),
                        ),
                                Text("\t\tClass Description: ${paintData['pclassDescription']}",
                                    style: GoogleFonts.baskervville(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: fontSize*1.1
                                    )
                                ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 0.5.h,
                            horizontal: 0.h,
                          ),
                        ),
                                Text("\t\tCertificate Provided: ${paintData['pselectedCertificate'] == 'pCertificate.yes' ? 'Yes' : 'No'}",
                                    style: GoogleFonts.baskervville(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: fontSize*1.1
                                    )
                                ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 0.5.h,
                            horizontal: 0.h,
                          ),
                        ),
                                Text("\t\tPreparation for Exam: ${paintData['pselectedExam'] == 'pExam.yes' ? 'Yes' : 'No'}",
                                    style: GoogleFonts.baskervville(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: fontSize*1.1
                                    )
                                ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 2.h,
                            horizontal: 0.h,
                          ),
                        ),


            // Text("Class Address: ${danceData['Class-Address']}"),


            // Add more details as needed
          ],
                    ),
                ),
          ),
          ),


      ]))));
    }
    );
  }
}