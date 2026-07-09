import 'package:flutter/material.dart';

import '../services/profile_service.dart';

import 'ai_screen.dart';
import 'market_screen.dart';
import 'profile_screen.dart';
import 'disease_detection_screen.dart';



class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});


  @override
  State<HomeScreen> createState() => _HomeScreenState();

}




class _HomeScreenState extends State<HomeScreen> {


  final ProfileService profileService = ProfileService();


  Map<String, dynamic>? farmer;


  bool loading = true;



  @override
  void initState() {

    super.initState();

    loadProfile();

  }





  Future<void> loadProfile() async {


    final data = await profileService.getProfile();



    if(!mounted) return;



    setState(() {

      farmer = data;

      loading = false;

    });


  }






  @override
  Widget build(BuildContext context) {


    if(loading){

      return const Scaffold(

        body: Center(

          child:CircularProgressIndicator(),

        ),

      );

    }





    return Scaffold(



      appBar: AppBar(


        title:
        const Text(
          "Agri AI Dashboard",
        ),


        backgroundColor:Colors.green,


        foregroundColor:Colors.white,


      ),





      body:SingleChildScrollView(



        padding:
        const EdgeInsets.all(20),




        child:Column(


          crossAxisAlignment:
          CrossAxisAlignment.start,



          children:[




            Text(


              "Welcome ${farmer?['name'] ?? 'Farmer'} 👋",



              style:
              const TextStyle(


                fontSize:28,


                fontWeight:FontWeight.bold,


              ),



            ),





            const SizedBox(height:10),






            Text(


              "Region: ${farmer?['region'] ?? 'Not Added'}",



              style:
              const TextStyle(


                fontSize:16,


              ),



            ),





            Text(


              "Farm Size: ${farmer?['farm_size'] ?? 'Not Added'}",



              style:
              const TextStyle(


                fontSize:16,


              ),



            ),





            const SizedBox(height:30),






            dashboardCard(


              context,


              Icons.camera_alt,


              "Scan Crop",


              "Detect crop diseases using AI",


              const DiseaseDetectionScreen(),


            ),





            dashboardCard(


              context,


              Icons.smart_toy,


              "Ask AI",


              "Get instant farming advice",


              const AiScreen(),


            ),





            dashboardCard(


              context,


              Icons.store,


              "Market",


              "View crop prices and opportunities",


              const MarketScreen(),


            ),






            dashboardCard(


              context,


              Icons.person,


              "Profile",


              "Manage your farmer account",


              const ProfileScreen(),


            ),






            const SizedBox(height:30),






            const Text(


              "Today's Farming Tip 🌱",



              style:
              TextStyle(


                fontSize:22,


                fontWeight:FontWeight.bold,


              ),



            ),






            const SizedBox(height:15),






            Card(


              elevation:3,



              child:Padding(


                padding:
                const EdgeInsets.all(18),




                child:Column(


                  crossAxisAlignment:
                  CrossAxisAlignment.start,



                  children: const [



                    Text(

                      "☕ Monitor coffee leaves for yellowing after heavy rainfall.",

                      style:TextStyle(

                        fontSize:16,

                      ),

                    ),





                    SizedBox(height:10),





                    Text(

                      "💧 Irrigate only when soil moisture is low.",

                      style:TextStyle(

                        fontSize:16,

                      ),

                    ),






                    SizedBox(height:10),





                    Text(

                      "🌱 Early disease detection improves crop yield.",

                      style:TextStyle(

                        fontSize:16,

                      ),

                    ),



                  ],


                ),


              ),


            ),




          ],



        ),



      ),


    );


  }







  Widget dashboardCard(


      BuildContext context,


      IconData icon,


      String title,


      String subtitle,


      Widget page,


      ){



    return Card(


      elevation:3,



      margin:
      const EdgeInsets.only(bottom:15),




      child:ListTile(



        leading:CircleAvatar(


          backgroundColor:
          Colors.green,



          child:Icon(


            icon,


            color:Colors.white,


          ),


        ),






        title:Text(


          title,


          style:
          const TextStyle(


            fontWeight:FontWeight.bold,


          ),


        ),





        subtitle:Text(subtitle),





        trailing:
        const Icon(

          Icons.arrow_forward_ios,

        ),






        onTap:(){



          Navigator.push(


            context,


            MaterialPageRoute(


              builder:(context)=>page,


            ),


          );



        },



      ),



    );



  }



}