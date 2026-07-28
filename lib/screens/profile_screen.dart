import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../services/profile_service.dart';

import 'history_screen.dart';
import 'analytics_screen.dart';
import 'settings_screen.dart';
import 'payments_screen.dart';



class ProfileScreen extends StatefulWidget {

  const ProfileScreen({super.key});


  @override
  State<ProfileScreen> createState() =>
      _ProfileScreenState();

}




class _ProfileScreenState extends State<ProfileScreen> {


  final ProfileService profileService =
      ProfileService();



  Map<String,dynamic>? farmer;


  bool loading = true;




  @override
  void initState(){

    super.initState();

    loadProfile();

  }





  Future<void> loadProfile() async {


    try{


      final data =
          await profileService.getProfile();



      setState(() {

        farmer = data;

        loading = false;

      });


    }

    catch(e){


      debugPrint(
        "Profile error: $e"
      );


      setState(() {

        loading = false;

      });


    }


  }






  Future<void> logout() async {


    await profileService.logout();



    if(!mounted) return;



    Navigator.pushReplacementNamed(

      context,

      '/login',

    );


  }







  @override
  Widget build(BuildContext context){


    return Scaffold(


      appBar: AppBar(


        title:

        const Text(

          "Farmer Profile",

        ),


        backgroundColor:

        Colors.green,


        foregroundColor:

        Colors.white,


      ),





      body:


      loading


      ?


      const Center(

        child:

        CircularProgressIndicator(),

      )





      :


      farmer == null


      ?


      const Center(

        child:

        Text(

          "Profile not found",

        ),

      )





      :


      SingleChildScrollView(


        padding:

        const EdgeInsets.all(20),




        child:


        Column(



          children:[




            const CircleAvatar(


              radius:45,


              backgroundColor:

              Colors.green,


              child:

              Icon(


                Icons.person,


                size:50,


                color:

                Colors.white,


              ),


            ),






            const SizedBox(

              height:25,

            ),






            profileItem(


              Icons.person,


              "Name",


              farmer!['name'],


            ),





            profileItem(


              Icons.email,


              "Email",


              farmer!['email'],


            ),





            profileItem(


              Icons.location_on,


              "Region",


              farmer!['region'],


            ),





            profileItem(


              Icons.agriculture,


              "Farm Size",


              farmer!['farm_size'],


            ),







            const SizedBox(

              height:25,

            ),






            const Align(


              alignment:

              Alignment.centerLeft,


              child:

              Text(


                "Farmer Tools",


                style:

                TextStyle(


                  fontSize:20,


                  fontWeight:

                  FontWeight.bold,


                ),


              ),


            ),






            const SizedBox(

              height:10,

            ),






            profileButton(


              context,


              Icons.history,


              "Disease History",


              const HistoryScreen(),


            ),






            profileButton(


              context,


              Icons.analytics,


              "Farm Analytics",


              const AnalyticsScreen(),


            ),






            profileButton(


              context,


              Icons.settings,


              "Settings",


              const SettingsScreen(),


            ),






            // ==============================
            // PAYMENTS UPDATED
            // ==============================


            Card(


              child:

              ListTile(



                leading:

                const Icon(


                  Icons.payment,


                  color:

                  Colors.green,


                ),





                title:

                const Text(


                  "Payments",


                  style:

                  TextStyle(


                    fontWeight:

                    FontWeight.bold,


                  ),


                ),





                trailing:

                const Icon(


                  Icons.arrow_forward_ios,


                ),






                onTap:(){



                  Navigator.push(


                    context,



                    MaterialPageRoute(


                      builder: (_) => PaymentsScreen(


                        farmerId:

                        farmer!['id'],


                      ),


                    ),


                  );



                },



              ),


            ),






            const SizedBox(

  height:25,

),



// ==============================
// TEMP CLEAR SUPABASE SESSION
// ==============================

SizedBox(

  width:
  double.infinity,

  height:
  55,


  child:

  ElevatedButton(

    onPressed: () async {


      await Supabase.instance.client.auth.signOut();


      debugPrint(
        "SIGNED OUT"
      );


      if(!mounted) return;


      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(

          content:

          Text(

            "Session cleared. Login again.",

          ),

        ),

      );


    },


    style:

    ElevatedButton.styleFrom(

      backgroundColor:

      Colors.orange,

    ),



    child:

    const Text(

      "CLEAR SESSION",


      style:

      TextStyle(

        color:

        Colors.white,

      ),

    ),


  ),

),




const SizedBox(

  height:15,

),




// ==============================
// NORMAL LOGOUT
// ==============================

SizedBox(

  width:
  double.infinity,

  height:
  55,


  child:

  ElevatedButton(

    onPressed:

    logout,


    style:

    ElevatedButton.styleFrom(

      backgroundColor:

      Colors.red,

    ),


    child:

    const Text(

      "LOGOUT",


      style:

      TextStyle(

        color:

        Colors.white,

      ),

    ),

  ),

)

            

            







            



              

              



              

              






              

              



                

                






                

                


                  

                  


                






                

                



                  



                  

                  


                  

                    


                  



                



              



            





          ],



        ),



      ),



    );


  }








  Widget profileButton(


      BuildContext context,


      IconData icon,


      String title,


      Widget page,


  ){



    return Card(


      child:

      ListTile(



        leading:

        Icon(


          icon,


          color:

          Colors.green,


        ),





        title:

        Text(


          title,


          style:

          const TextStyle(


            fontWeight:

            FontWeight.bold,


          ),


        ),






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








  Widget profileItem(


      IconData icon,


      String title,


      String? value,


  ){



    return Card(


      child:

      ListTile(



        leading:

        Icon(


          icon,


          color:

          Colors.green,


        ),





        title:

        Text(title),





        subtitle:

        Text(


          value ?? "Not available",


        ),



      ),



    );



  }



}