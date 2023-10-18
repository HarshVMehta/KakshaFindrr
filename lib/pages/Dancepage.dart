
import 'package:carousel_slider/carousel_slider.dart';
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
                                    'assets/dance1.png',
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
    return Sizer(builder: (context, orientation, deviceType)
    {
      double fontSize = MediaQuery
          .of(context)
          .size
          .width * 0.04;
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
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/bg1.jpg"),
                  opacity: 0.8, // Replace with your image path
                  fit: BoxFit
                      .cover, // You can adjust this based on your image's aspect ratio
                ),
              ),
              child: Padding(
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
                            Container(
                              margin: EdgeInsets.all(6.0),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5.0),
                                image: DecorationImage(
                                  image: NetworkImage(
                                      "https://media.giphy.com/media/lr9Pp5Nr4kHm/giphy.gif"),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            //1st Image of Slider
                            Container(
                              margin: EdgeInsets.all(6.0),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5.0),
                                image: DecorationImage(
                                  image: NetworkImage(
                                      "https://i.gifer.com/ACHh.gif"),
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
                                      "https://media.tenor.com/images/e923f6b1d74f73edec4f49b4fd5407a7/tenor.gif"),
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
                            autoPlayAnimationDuration: Duration(
                                milliseconds: 1000),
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
                          width: double.infinity,
                          // Make sure the container takes up the full width.
                          alignment: Alignment.center,
                          // Center the child within the container.
                          child: Text("${danceData['Class-name']}",
                              style: GoogleFonts.baskervville(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: fontSize * 1.8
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
                            height: 280,
                            width: 370,
                            child: Card(
                                elevation: 10,
                                //color: Color(0xFFF1E6FF),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                  side: BorderSide(
                                      color: Colors.deepPurple, width: 1.2),
                                ),
                                child: SingleChildScrollView(

                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment
                                        .start,
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          vertical: 1.5.h,
                                          horizontal: 0.h,
                                        ),
                                      ),
                                      //Text("Teacher Name: ${coachingData['TeacherUsername']}"),
                                      Text(
                                        "\t\tClass Name : ${danceData['Class-name']}",
                                        style: GoogleFonts.baskervville(
                                            color: Colors.black,
                                            fontWeight: FontWeight.bold,
                                            fontSize: fontSize * 1.1
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          vertical: 0.5.h,
                                          horizontal: 0.h,
                                        ),
                                      ),
                                      Text(
                                          "\t\tClass Address : ${danceData['Class-Address']}, ${danceData['Class2city']}",style: GoogleFonts.baskervville(
                                      color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                          fontSize: fontSize * 1.1
                                      ),
                                ),
                                      Text(
                                        " \t\t${danceData['Class-pincode']}",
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
                                      Text(
                                          "\t\tDance Type : ${danceData['danceType']}",style: GoogleFonts.baskervville(
                                      color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                          fontSize: fontSize * 1.1
                                      ),
                            ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 0.5.h,
                              horizontal: 0.h,
                            ),
                          ),
                                      Text(
                                          "\t\tTeacher Name : ${danceData['Teacher_Name']}",style: GoogleFonts.baskervville(
                                      color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                          fontSize: fontSize * 1.1
                                      ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 0.5.h,
                            horizontal: 0.h,
                          ),
                        ),
                                      Text(
                                          "\t\tBatch Size : ${danceData['DnumberOfStudents']}",style: GoogleFonts.baskervville(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                          fontSize: fontSize * 1.1
                                      ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          vertical: 0.5.h,
                                          horizontal: 0.h,
                                        ),
                                      ),
                                      Text(
                                          "\t\tClass Description : ${danceData['dclassDescription']}",
                                        style: GoogleFonts.baskervville(
                                            color: Colors.black,
                                            fontWeight: FontWeight.bold,
                                            fontSize: fontSize * 1.1
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          vertical: 0.5.h,
                                          horizontal: 0.h,
                                        ),
                                      ),
                                      Text(
                                          "\t\tCertificate Provided : ${danceData['dselectedCertificate'] ==
                                              'dCertificate.yes'
                                              ? 'Yes'
                                              : 'No'}",style: GoogleFonts.baskervville(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                          fontSize: fontSize * 1.1
                                      ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          vertical: 0.5.h,
                                          horizontal: 0.h,
                                        ),
                                      ),
                                      Text(
                                          "\t\tPreparation for Exam : ${danceData['dselectedExam'] ==
                                              'dExam.yes' ? 'Yes' : 'No'}",style: GoogleFonts.baskervville(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                          fontSize: fontSize * 1.1
                                      ),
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
                                )
                            )
                        )
                      ]
                  )
              )
          )
      );
    }
    );
  }
}