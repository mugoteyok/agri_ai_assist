import 'package:flutter/material.dart';


import 'home_screen.dart';
import 'profile_screen.dart';
import 'ai_screen.dart';
import 'market_screen.dart';
import 'disease_detection_screen.dart';




class RootScreen extends StatefulWidget {


  const RootScreen({super.key});


  @override
  State<RootScreen> createState() =>
      _RootScreenState();


}





class _RootScreenState extends State<RootScreen> {



  int index = 0;




  final pages = [



    const HomeScreen(),



    const DiseaseDetectionScreen(),



    const MarketScreen(),



    const AiScreen(),



    const ProfileScreen(),



  ];






  @override
  Widget build(BuildContext context) {


    return Scaffold(



      body: pages[index],






      bottomNavigationBar: NavigationBar(



        selectedIndex: index,



        onDestinationSelected: (value) {


          setState(() {


            index = value;


          });


        },



        destinations: const [




          NavigationDestination(

            icon: Icon(Icons.home),

            label: "Home",

          ),





          NavigationDestination(

            icon: Icon(Icons.camera_alt),

            label: "Scan",

          ),





          NavigationDestination(

            icon: Icon(Icons.store),

            label: "Market",

          ),





          NavigationDestination(

            icon: Icon(Icons.smart_toy),

            label: "AI",

          ),





          NavigationDestination(

            icon: Icon(Icons.person),

            label: "Profile",

          ),



        ],



      ),



    );


  }



}