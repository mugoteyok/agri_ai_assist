import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import 'register_screen.dart';


class LoginScreen extends StatefulWidget {

  const LoginScreen({super.key});


  @override
  State<LoginScreen> createState() => _LoginScreenState();

}



class _LoginScreenState extends State<LoginScreen> {


  final AuthService auth = AuthService();


  final emailController = TextEditingController();

  final passwordController = TextEditingController();


  bool isLoading = false;



  Future<void> login() async {


    setState(() {

      isLoading = true;

    });



    try {


      await auth.loginFarmer(

        email: emailController.text.trim(),

        password: passwordController.text.trim(),

      );



      if (!mounted) return;



      Navigator.pushReplacementNamed(

        context,

        '/home',

      );



    }


    catch(e){


      ScaffoldMessenger.of(context).showSnackBar(


        const SnackBar(

          content: Text(

            "Login failed. Check your email and password.",

          ),

        ),


      );


    }



    finally {


      setState(() {

        isLoading = false;

      });


    }


  }




  @override
  void dispose(){


    emailController.dispose();

    passwordController.dispose();


    super.dispose();

  }





  @override
  Widget build(BuildContext context) {


    return Scaffold(


      backgroundColor: Colors.green.shade50,



      body: SafeArea(


        child: Center(


          child: SingleChildScrollView(


            padding: const EdgeInsets.symmetric(horizontal:30),



            child: Column(


              crossAxisAlignment: CrossAxisAlignment.stretch,



              children: [



                const Icon(

                  Icons.agriculture,

                  size:100,

                  color:Colors.green,

                ),



                const SizedBox(height:20),




                const Text(

                  "Agri AI Assist UG",

                  textAlign:TextAlign.center,

                  style:TextStyle(

                    fontSize:30,

                    fontWeight:FontWeight.bold,

                    color:Colors.green,

                  ),

                ),




                const SizedBox(height:10),




                const Text(

                  "Welcome Back Farmer",

                  textAlign:TextAlign.center,

                  style:TextStyle(

                    fontSize:18,

                    color:Colors.black54,

                  ),

                ),




                const SizedBox(height:40),




                TextField(


                  controller:emailController,


                  keyboardType:TextInputType.emailAddress,


                  decoration:InputDecoration(


                    labelText:"Email",


                    prefixIcon:const Icon(Icons.email),


                    border:OutlineInputBorder(


                      borderRadius:BorderRadius.circular(15),


                    ),


                  ),


                ),




                const SizedBox(height:20),




                TextField(


                  controller:passwordController,


                  obscureText:true,


                  decoration:InputDecoration(


                    labelText:"Password",


                    prefixIcon:const Icon(Icons.lock),


                    border:OutlineInputBorder(


                      borderRadius:BorderRadius.circular(15),


                    ),


                  ),


                ),




                const SizedBox(height:30),




                SizedBox(


                  height:55,



                  child:ElevatedButton(


                    onPressed:isLoading ? null : login,



                    style:ElevatedButton.styleFrom(


                      backgroundColor:Colors.green,


                      shape:RoundedRectangleBorder(


                        borderRadius:BorderRadius.circular(15),


                      ),


                    ),



                    child:isLoading



                    ? const CircularProgressIndicator(


                        color:Colors.white,


                      )



                    : const Text(


                      "LOGIN",


                      style:TextStyle(


                        fontSize:18,


                        color:Colors.white,


                      ),


                    ),


                  ),


                ),




                const SizedBox(height:15),




                TextButton(


                  onPressed:(){


                    // Add reset password later


                  },


                  child:const Text(

                    "Forgot Password?",

                  ),


                ),




                const SizedBox(height:20),





                Row(


                  mainAxisAlignment:MainAxisAlignment.center,



                  children:[



                    const Text(

                      "Don't have an account?",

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


                      child:const Text(

                        "Create Account",

                      ),


                    ),



                  ],


                ),



              ],


            ),


          ),


        ),


      ),


    );


  }


}