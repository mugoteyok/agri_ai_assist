import 'package:flutter/material.dart';

import '../services/auth_service.dart';



class RegisterScreen extends StatefulWidget {

  const RegisterScreen({super.key});


  @override
  State<RegisterScreen> createState() =>
      _RegisterScreenState();

}





class _RegisterScreenState extends State<RegisterScreen> {


  final AuthService auth = AuthService();



  final nameController =
      TextEditingController();


  final phoneController =
      TextEditingController();


  final emailController =
      TextEditingController();


  final passwordController =
      TextEditingController();


  final confirmPasswordController =
      TextEditingController();




  bool isLoading = false;







  Future<void> register() async {


    if(nameController.text.trim().isEmpty ||
       emailController.text.trim().isEmpty ||
       passwordController.text.trim().isEmpty){


      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(

          content:
          Text("Please fill all required fields"),

        ),

      );


      return;

    }






    if(passwordController.text !=
       confirmPasswordController.text){


      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(

          content:
          Text("Passwords do not match"),

        ),

      );


      return;

    }






    setState(() {

      isLoading = true;

    });







    try {



      await auth.registerFarmer(


        email:
        emailController.text.trim(),



        password:
        passwordController.text.trim(),



        name:
        nameController.text.trim(),



        region:
        "Uganda",



        farmSize:
        "Not Added",


      );







      if(!mounted) return;





      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(

          content:
          Text(
            "Account created successfully",
          ),

        ),

      );






      Navigator.pushReplacementNamed(

        context,

        '/home',

      );






    }


    catch(e){



      if(!mounted) return;



      ScaffoldMessenger.of(context).showSnackBar(

        SnackBar(

          content:
          Text(
            e.toString(),
          ),

        ),

      );



    }




    finally {



      if(mounted){

        setState(() {

          isLoading = false;

        });

      }


    }



  }








  @override
  void dispose(){


    nameController.dispose();

    phoneController.dispose();

    emailController.dispose();

    passwordController.dispose();

    confirmPasswordController.dispose();


    super.dispose();


  }








  Widget inputField({

    required TextEditingController controller,

    required String label,

    required IconData icon,

    bool password = false,

  }){


    return TextField(


      controller:controller,


      obscureText:password,



      decoration:InputDecoration(


        labelText:label,


        prefixIcon:
        Icon(icon),



        border:
        OutlineInputBorder(

          borderRadius:
          BorderRadius.circular(15),

        ),


      ),


    );


  }









  @override
  Widget build(BuildContext context){



    return Scaffold(



      backgroundColor:
      Colors.green.shade50,





      appBar:AppBar(



        title:
        const Text(
          "Create Account",
        ),



        backgroundColor:
        Colors.green,



        foregroundColor:
        Colors.white,


      ),







      body:SafeArea(



        child:SingleChildScrollView(



          padding:
          const EdgeInsets.all(30),





          child:Column(



            crossAxisAlignment:
            CrossAxisAlignment.stretch,



            children:[





              const Icon(

                Icons.person_add_alt_1,

                size:90,

                color:Colors.green,

              ),





              const SizedBox(height:20),






              const Text(



                "Join Agri AI Assist UG",



                textAlign:
                TextAlign.center,



                style:
                TextStyle(

                  fontSize:28,

                  fontWeight:
                  FontWeight.bold,

                ),



              ),





              const SizedBox(height:30),






              inputField(

                controller:
                nameController,

                label:
                "Full Name",

                icon:
                Icons.person,

              ),






              const SizedBox(height:20),






              inputField(

                controller:
                phoneController,

                label:
                "Phone Number",

                icon:
                Icons.phone,

              ),






              const SizedBox(height:20),






              inputField(

                controller:
                emailController,

                label:
                "Email Address",

                icon:
                Icons.email,

              ),






              const SizedBox(height:20),






              inputField(

                controller:
                passwordController,

                label:
                "Password",

                icon:
                Icons.lock,

                password:true,

              ),






              const SizedBox(height:20),






              inputField(

                controller:
                confirmPasswordController,

                label:
                "Confirm Password",

                icon:
                Icons.lock_outline,

                password:true,

              ),






              const SizedBox(height:35),






              SizedBox(



                height:55,



                child:
                ElevatedButton(



                  onPressed:
                  isLoading
                  ? null
                  : register,





                  style:
                  ElevatedButton.styleFrom(



                    backgroundColor:
                    Colors.green,



                    shape:
                    RoundedRectangleBorder(

                      borderRadius:
                      BorderRadius.circular(15),

                    ),


                  ),





                  child:
                  isLoading



                  ? const CircularProgressIndicator(

                      color:
                      Colors.white,

                    )



                  : const Text(

                      "CREATE ACCOUNT",

                      style:
                      TextStyle(

                        color:
                        Colors.white,

                        fontSize:18,

                      ),

                    ),



                ),



              ),







              TextButton(



                onPressed:(){


                  Navigator.pop(context);


                },



                child:
                const Text(

                  "Already have an account? Login",

                ),


              )




            ],



          ),



        ),



      ),



    );


  }



}