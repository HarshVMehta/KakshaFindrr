
import 'package:carousel_slider/carousel_slider.dart';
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
            '${karateData['Class-name']} Details',
            style: GoogleFonts.baskervville(
              textStyle: TextStyle(
                color: Colors.white,
                fontSize: fontSize * 1.2,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),          body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/bg1.jpg"),
            opacity: 0.8, // Replace with your image path
            fit: BoxFit.cover, // You can adjust this based on your image's aspect ratio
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
                      "https://i.pinimg.com/originals/5c/a5/3b/5ca53b3c4ced7ecde4735d705866cded.jpg"),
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
                      "https://th.bing.com/th/id/R.39a9a50a562b09186e134c68d7a1f9fb?rik=l%2bsxCMdGD1O6%2bw&riu=http%3a%2f%2f4.bp.blogspot.com%2f_uXxQZPIM_ZQ%2fTIF6WSLDroI%2fAAAAAAAAAGo%2fIuZC6bcScZU%2fs1600%2fDSC_0128.JPG&ehk=nu5l1g0O35ItrnGeK2efEAn8xbmr7FRGfKNdC%2fS5Aeo%3d&risl=&pid=ImgRaw&r=0"),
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
                      "https://i.ytimg.com/vi/800P5u2OwBU/maxresdefault.jpg"),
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
          child:Text("${karateData['Class-name']}",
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
          height: 260,
          width: 370,
          child: Card(
            elevation: 10,
            //color: Color(0xFFF1E6FF),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
              side: BorderSide(color: Colors.deepPurple, width: 1.2),
            ),
            child: SingleChildScrollView(

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 1.5.h,
                      horizontal: 2.h,
                    ),
                  ),
                  //Text("Teacher Name: ${coachingData['TeacherUsername']}"),
                  Text("\t\tClass Name : ${karateData['Class-name']}",
                      style: GoogleFonts.baskervville(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: fontSize*1.2
                      )
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 0.5.h,
                      horizontal: 0.h,
                    ),
                  ),
                  Text(
                      "\t\tClass Address : ${karateData['Class-Address']}, ${karateData['Class2city']}, ${karateData['Class2pincode']}",
                      maxLines: 2,
                      style: GoogleFonts.baskervville(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: fontSize*1.2
                      )
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 0.5.h,
                      horizontal: 0.h,
                    ),
                  ),
                  Text("\t\tDance Type : ${karateData['karateType']}",
                      style: GoogleFonts.baskervville(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: fontSize*1.2
                      )),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 0.5.h,
                      horizontal: 0.h,
                    ),
                  ),
                  Text("\t\tTeacher Name : ${karateData['Teacher_Name']}",
                      style: GoogleFonts.baskervville(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: fontSize*1.2
                      )
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 0.5.h,
                      horizontal: 0.h,
                    ),
                  ),
                  Text("\t\tBatch Size : ${karateData['knumberOfStudents']}",
                      style: GoogleFonts.baskervville(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: fontSize*1.2
                      )
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 0.5.h,
                      horizontal: 0.h,
                    ),
                  ),
                  Text("\t\tClass Description : ${karateData['kclassDescription']}",
                      style: GoogleFonts.baskervville(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,fontSize: fontSize*1.2
                      )
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 0.5.h,
                      horizontal: 0.h,
                    ),
                  ),
                  Text(
                      "\t\tCertificate Provided : ${karateData['kselectedCertificate'] ==
                          'kCertificate.yes' ? 'Yes' : 'No'}",
                      style: GoogleFonts.baskervville(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: fontSize*1.2
                      )
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 0.5.h,
                      horizontal: 0.h,
                    ),
                  ),
                  Text("\t\tPreparation for Exam : ${karateData['kselectedExam'] ==
                      'kExam.yes' ? 'Yes' : 'No'}",
                      style: GoogleFonts.baskervville(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: fontSize*1.2
                      )),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 2.h,
                      horizontal: 0.h,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        ]
      )
      ),
      ),
      );
    }
    );
  }
}