import 'package:flutter/material.dart';

import 'login_screen.dart';
import 'register_screen.dart';


class WelcomeScreen extends StatelessWidget {


  const WelcomeScreen({super.key});



  @override
  Widget build(BuildContext context){


    return Scaffold(


      body:Center(


        child:Column(


          mainAxisAlignment:
              MainAxisAlignment.center,


          children:[


            const Icon(

              Icons.agriculture,

              size:100,

              color:Colors.green,

            ),


            const SizedBox(height:20),


            const Text(

              "Welcome to Agri AI Assist UG",

              style:TextStyle(

                fontSize:24,

                fontWeight:FontWeight.bold,

              ),

            ),


            ElevatedButton(

              onPressed:(){

                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder:(_)=>const LoginScreen(),

                  ),

                );

              },

              child:const Text("Login"),

            ),


            TextButton(

              onPressed:(){

                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder:(_)=>const RegisterScreen(),

                  ),

                );

              },

              child:const Text("Create Account"),

            )


          ],

        ),

      ),

    );


  }

}