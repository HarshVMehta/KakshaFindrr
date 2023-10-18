import 'package:carousel_slider/carousel_slider.dart';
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
            //1st Image of Slider
                  Container(
                margin: EdgeInsets.all(6.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5.0),
                  image: DecorationImage(
                    image: NetworkImage(
                        "https://images.indianexpress.com/2016/06/private-coaching-kota1200.jpg"),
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
                          "https://wgbl.co/uploads/bootsy/image/53/large_Coaching_Class_Advertising_JPG.jpg"),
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
                        "https://th.bing.com/th/id/R.272c92c8746bddfdcf2184e1d5d56bfe?rik=eqEw8lpKeTRmIg&riu=http%3a%2f%2fwww.excelssc.com%2fSSC-classroom4.jpg&ehk=Loezr273vxxHe%2bESsrjEvo0gJk6KkVq3pZ8HJzMcJ3Y%3d&risl=&pid=ImgRaw&r=0"),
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
                  child:Text("${coachingData['Class-name']}",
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
              height: 320,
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
                            Text("\t\tClass Name: ${coachingData['Class-name']}",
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
                                "\t\tClass Address:  ${coachingData['Class-Address']},\t\t ${coachingData['Class-city']}",
                                maxLines: 2,
                                style: GoogleFonts.baskervville(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                    fontSize: fontSize*1.1
                                )
                            ),
                            Text(
                                  " \t\t${coachingData['Class-pincode']}",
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
                                "\t\tMedium: ${coachingData['Cmedium'] ??
                                    "Teacher hasn't entered"}",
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
                                "\t\tBoard : ${coachingData['Cboard'] ??
                                    "Teacher hasn't entered"}",style: GoogleFonts.baskervville(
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
                                "\t\tSubject : ${coachingData['CSubject'] ??
                                    "Teacher hasn't entered"}",style: GoogleFonts.baskervville(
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
                                "\t\tDescription : ${coachingData['CDescription'] ??
                                    "Teacher hasnt entered"}",style: GoogleFonts.baskervville(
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
                                "\t\tNumber of students per batch : ${coachingData['Cstudentperbatch'] ??
                                    "Teacher hasnt entered"}",style: GoogleFonts.baskervville(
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
                                "\t\tMorning-batch : ${coachingData['Morning-Batch'] ??
                                    "Morning Batch Not Available"}",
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
                                "\t\tNoon-batch : ${coachingData['Noon-Batch'] ??
                                    "Noon Batch Not Available"}",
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
                                "\t\tEvening-batch : ${coachingData['Evening-Batch'] ??
                                    "Evening Batch Not Available"}",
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
                                "\t\tNight-batch : ${coachingData['Night-Batch'] ??
                                    "Night Batch Not Available"}",style: GoogleFonts.baskervville(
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
                                "\t\tDoes-it provide certificate? : ${coachingData['Cselectedcertificate'] ==
                                    'cCertificate.yes' ? 'Yes' : 'No'}",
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
                                "\t\tDoes-it has seperate girl's batch? : ${coachingData['Cselectedbatch'] ==
                                    'cBatch.yes' ? 'Yes' : 'No'}",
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
                                "\t\tAverage Result of Class : ${coachingData['Cselectedavgresult'] ??
                                    "Teacher hasn't mentioned"}"
                                ,
                                style: GoogleFonts.baskervville(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: fontSize*1.1
                                )
                            ),

                            Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: 3.h,
                                horizontal: 0.h,
                              ),
                            ),
                            ]// Add more details as needed
          ),
        ),
        ),
      )
                ]
        ),

      )));
    }
    );
  }
}