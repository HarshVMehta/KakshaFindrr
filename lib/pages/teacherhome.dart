import 'package:classfindr/pages/Coachingpage.dart';
import 'package:classfindr/pages/Dancepage.dart';
import 'package:classfindr/pages/Karatepage.dart';
import 'package:classfindr/pages/Paintingpage.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/routes.dart';

class teacherhome extends StatefulWidget {
  @override
  _teacherhomeState createState() => _teacherhomeState();
}

class _teacherhomeState extends State<teacherhome> {
  bool isDark = false;
  final List<String> _allClasses = [
    "Coaching Class",
    "Dance Class",
    "Painting Class",
    "Karate Class",
  ];
  final coaching = "assets/coaching.png";
  List<String> _filteredClasses = [];
  int _currentIndex = 0;

  @override
  initState() {
    // Initially, no classes are shown
    _filteredClasses = [];
    super.initState();
  }

  // This function is called whenever the text field changes
  void _runFilter(String enteredKeyword) {
    List<String> results = [];
    if (enteredKeyword.isNotEmpty) {
      results = _allClasses
          .where((className) =>
          className.toLowerCase().contains(enteredKeyword.toLowerCase()))
          .toList();
      // We use the toLowerCase() method to make it case-insensitive
    }

    // Refresh the UI
    setState(() {
      _filteredClasses = results;
    });
  }
  void _navigateToClassDetailPage(String selectedClass) {
    if (selectedClass.toLowerCase() == "coaching class") {
      Navigator.pushNamed(context, MyRoutes.coachingpg);
    } else if (selectedClass.toLowerCase() == "dance class") {
      Navigator.pushNamed(context, MyRoutes.coachingpg);
    } else if (selectedClass.toLowerCase() == "painting class") {
      Navigator.pushNamed(context, MyRoutes.coachingpg);
    } else if (selectedClass.toLowerCase() == "karate class") {
      Navigator.pushNamed(context, MyRoutes.coachingpg);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      final ThemeData themeData = ThemeData(
          useMaterial3: true,
          brightness: isDark ? Brightness.dark : Brightness.light);
      double fontSize = MediaQuery
          .of(context)
          .size
          .width * 0.05;
      return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: themeData,
          home: Scaffold(
              appBar: AppBar(
                backgroundColor: Color(0xFF7b2cbf),
                title: Text(
                  "Home",
                  style: GoogleFonts.notoSerif(
                    textStyle: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              body: Container(
                  child: Form(
                      child: Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: 0.5.h,
                                horizontal: 0.h,
                              ),
                            ),
                            Container(
                              child: SearchAnchor(
                                builder: (BuildContext context,
                                    SearchController controller) {
                                  return SearchBar(
                                    controller: controller,
                                    padding: const MaterialStatePropertyAll<
                                        EdgeInsets>(
                                        EdgeInsets.symmetric(
                                            horizontal: 16.0)),
                                    onTap: () {
                                      controller.openView();
                                    },
                                    onChanged: (_) {
                                      controller.openView();
                                    },
                                    leading: const Icon(Icons.search),
                                    trailing: <Widget>[
                                      Tooltip(
                                        message: 'Change brightness mode',
                                        child: IconButton(
                                          isSelected: isDark,
                                          onPressed: () {
                                            setState(() {
                                              isDark = !isDark;
                                            });
                                          },
                                          icon: const Icon(
                                              Icons.wb_sunny_outlined),
                                          selectedIcon: const Icon(
                                              Icons.brightness_2_outlined),
                                        ),
                                      )
                                    ],
                                  );
                                },
                                suggestionsBuilder: (BuildContext context,
                                    SearchController controller) {
                                  return _allClasses.map((String className) {
                                    return ListTile(
                                      leading: Icon(Icons.search),
                                      title: Text(className),
                                      onTap: () {
                                        setState(() {
                                          controller.closeView(className);
                                        });
                                        _navigateToClassDetailPage(className);
                                      },
                                    );
                                  }).toList();
                                },
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: 1.h,
                                horizontal: 0.h,
                              ),
                            ),
                            Row(
                              children:[
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 0.h,
                                    horizontal: 0.5.h,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    // Navigate to CoachingDetails.dart when the card is tapped
                                    Navigator.push(context, MaterialPageRoute(builder: (context) => Coachingpage()));
                                  },
                                  child :Card(
                                    elevation: 10, // Control the shadow depth
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10.0), // Adjust the radius value to control the curve
                                    ),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: <Widget>[
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(9.0), // Match the shape with the Card's shape
                                          child: Container(
                                            width: 100,
                                            height: 120,
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Color(0xFF6F35A5), // Border color
                                                width: 2.0, // Border width
                                              ),),
                                            child: Image.asset(
                                              'assets/coaching.png', // Replace with your image asset path
                                              fit: BoxFit.cover, // This property ensures the image covers the square
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0), // Add padding to the text
                                          child: Text(
                                            'Coaching', // Replace with your desired text
                                            style: TextStyle(fontSize: 12.0, fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 0.h,
                                    horizontal: 0.5.h,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    // Navigate to CoachingDetails.dart when the card is tapped
                                    Navigator.push(context, MaterialPageRoute(builder: (context) => Dancepage()));
                                  },
                                  child :Card(
                                    elevation: 10, // Control the shadow depth
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10.0), // Adjust the radius value to control the curve
                                    ),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: <Widget>[
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(9.0), // Match the shape with the Card's shape
                                          child: Container(
                                            width: 100,
                                            height: 120,
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Color(0xFF6F35A5), // Border color
                                                width: 2.0, // Border width
                                              ),),
                                            child: Image.asset(
                                              'assets/dance1.png', // Replace with your image asset path
                                              fit: BoxFit.cover, // This property ensures the image covers the square
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0), // Add padding to the text
                                          child: Text(
                                            'Dance', // Replace with your desired text
                                            style: TextStyle(fontSize: 12.0, fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 2.h,
                                    horizontal: 0.5.h,
                                  ),
                                ),

                                GestureDetector(
                                  onTap: () {
                                    // Navigate to CoachingDetails.dart when the card is tapped
                                    Navigator.push(context, MaterialPageRoute(builder: (context) => Paintingpage()));
                                  },
                                  child :Card(
                                    elevation: 10, // Control the shadow depth
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10.0), // Adjust the radius value to control the curve
                                    ),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: <Widget>[
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(9.0), // Match the shape with the Card's shape
                                          child: Container(
                                            width: 100,
                                            height: 120,
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Color(0xFF6F35A5), // Border color
                                                width: 2.0, // Border width
                                              ),),
                                            child: Image.asset(
                                              'assets/painting.jpg', // Replace with your image asset path
                                              fit: BoxFit.cover, // This property ensures the image covers the square
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0), // Add padding to the text
                                          child: Text(
                                            'Painting', // Replace with your desired text
                                            style: TextStyle(fontSize: 12.0, fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: 1.5.h,
                                horizontal: 0.h,
                              ),
                            ),
                            Row(
                              children:[
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 0.h,
                                    horizontal: 0.5.h,
                                  ),
                                ),

                                GestureDetector(
                                  onTap: () {
                                    // Navigate to CoachingDetails.dart when the card is tapped
                                    Navigator.push(context, MaterialPageRoute(builder: (context) => Karatepage()));
                                  },
                                  child :Card(
                                    elevation: 10, // Control the shadow depth
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10.0), // Adjust the radius value to control the curve
                                    ),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: <Widget>[
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(9.0), // Match the shape with the Card's shape
                                          child: Container(
                                            width: 100,
                                            height: 120,
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Color(0xFF6F35A5), // Border color
                                                width: 2.0, // Border width
                                              ),),
                                            child: Image.asset(
                                              'assets/karate.png', // Replace with your image asset path
                                              fit: BoxFit.cover, // This property ensures the image covers the square
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0), // Add padding to the text
                                          child: Text(
                                            'Karate', // Replace with your desired text
                                            style: TextStyle(fontSize: 12.0, fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 0.h,
                                    horizontal: 0.5.h,
                                  ),
                                ),
                                Card(
                                  elevation: 10, // Control the shadow depth
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.0), // Adjust the radius value to control the curve
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: <Widget>[
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(9.0), // Match the shape with the Card's shape
                                        child: Container(
                                          width: 100,
                                          height: 120,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Color(0xFF6F35A5), // Border color
                                              width: 2.0, // Border width
                                            ),),
                                          child: Image.asset(
                                            'assets/singing.png', // Replace with your image asset path
                                            fit: BoxFit.cover, // This property ensures the image covers the square
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0), // Add padding to the text
                                        child: Text(
                                          'Singing', // Replace with your desired text
                                          style: TextStyle(fontSize: 12.0, fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 2.h,
                                    horizontal: 0.5.h,
                                  ),
                                ),
                                Card(
                                  elevation: 10, // Control the shadow depth
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.0), // Adjust the radius value to control the curve
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: <Widget>[
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(9.0), // Match the shape with the Card's shape
                                        child: Container(
                                          width: 100,
                                          height: 120,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Color(0xFF6F35A5), // Border color
                                              width: 2.0, // Border width
                                            ),),
                                          child: Image.asset(
                                            'assets/sports.png', // Replace with your image asset path
                                            fit: BoxFit.cover, // This property ensures the image covers the square
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0), // Add padding to the text
                                        child: Text(
                                          'Outdoor Games', // Replace with your desired text
                                          style: TextStyle(fontSize: 12.0, fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: 1.5.h,
                                horizontal: 0.h,
                              ),
                            ),
                            Row(
                              children:[
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 0.h,
                                    horizontal: 0.5.h,
                                  ),
                                ),

                                Card(
                                  elevation: 10, // Control the shadow depth
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.0), // Adjust the radius value to control the curve
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: <Widget>[
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(9.0), // Match the shape with the Card's shape
                                        child: Container(
                                          width: 100,
                                          height: 120,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Color(0xFF6F35A5), // Border color
                                              width: 2.0, // Border width
                                            ),),
                                          child: Image.asset(
                                            'assets/sportsin.png', // Replace with your image asset path
                                            fit: BoxFit.cover, // This property ensures the image covers the square
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0), // Add padding to the text
                                        child: Text(
                                          'Indoor Games', // Replace with your desired text
                                          style: TextStyle(fontSize: 12.0, fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Card(
                                  elevation: 10, // Control the shadow depth
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.0), // Adjust the radius value to control the curve
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: <Widget>[
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(9.0), // Match the shape with the Card's shape
                                        child: Container(
                                          width: 100,
                                          height: 120,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Color(0xFF6F35A5), // Border color
                                              width: 2.0, // Border width
                                            ),),
                                          child: Image.asset(
                                            'assets/cooking.png', // Replace with your image asset path
                                            fit: BoxFit.cover, // This property ensures the image covers the square
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0), // Add padding to the text
                                        child: Text(
                                          'Cooking', // Replace with your desired text
                                          style: TextStyle(fontSize: 12.0, fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 0.h,
                                    horizontal: 0.5.h,
                                  ),
                                ),
                                Card(
                                  elevation: 10, // Control the shadow depth
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.0), // Adjust the radius value to control the curve
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: <Widget>[
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(9.0), // Match the shape with the Card's shape
                                        child: Container(
                                          width: 100,
                                          height: 120,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Color(0xFF6F35A5), // Border color
                                              width: 2.0, // Border width
                                            ),),
                                          child: Image.asset(
                                            'assets/artcraft.png', // Replace with your image asset path
                                            fit: BoxFit.cover, // This property ensures the image covers the square
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0), // Add padding to the text
                                        child: Text(
                                          'Art & Craft', // Replace with your desired text
                                          style: TextStyle(fontSize: 12.0, fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: 0.h,
                                horizontal: 0.h,
                              ),
                            ),
                            BottomNavigationBar(
                              currentIndex: _currentIndex,
                              onTap: (index) {

                                // Handle bottom navigation item taps here
                                setState(() {
                                  _currentIndex = index;
                                });

                                // Add actions for each item here
                                if (index == 0) {
                                  Navigator.pushNamed(context,MyRoutes.homeRoute);
                                  // Handle Home item tap
                                  // You can navigate to the home screen or change content accordingly
                                } else if (index == 1) {
                                  Navigator.pushNamed(context,MyRoutes.membershipRoute);
                                  // Handle Favorites item tap
                                  // You can navigate to the favorites screen or change content accordingly
                                } else if (index == 2) {
                                  Navigator.pushNamed(context,MyRoutes.teacherprofile);
                                  // Handle Profile item tap
                                  // You can navigate to the profile screen or change content accordingly
                                }
                              },
                              items: [
                                BottomNavigationBarItem(
                                  icon: Icon(Icons.home),
                                  label: 'Home',
                                ),
                                BottomNavigationBarItem(
                                  icon: Icon(Icons.card_giftcard),
                                  label: 'Membership',
                                ),
                                BottomNavigationBarItem(
                                  icon: Icon(Icons.person),
                                  label: 'Profile',
                                ),
                              ],
                            ),
                          ])
                  )
              )
          )
      );
    });
  }

}