import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;


class AddProductScreen extends StatefulWidget {

  const AddProductScreen({
    super.key,
  });


  @override
  State<AddProductScreen> createState() =>
      _AddProductScreenState();

}



class _AddProductScreenState 
    extends State<AddProductScreen> {


  final cropController =
      TextEditingController();

  final descriptionController =
      TextEditingController();

  final quantityController =
      TextEditingController();

  final priceController =
      TextEditingController();

  final regionController =
      TextEditingController();



  bool loading = false;



  static const String apiUrl =
      "https://agri-market-ai-api.onrender.com/api/marketplace/products";



  // Replace later with Supabase Auth user id

  final String farmerId =
      "4dd0b7c3-fcb9-4490-a4e4-79017c1c9489";





  Future<void> createProduct() async {


    setState(() {

      loading = true;

    });



    try {


      final response = await http.post(

        Uri.parse(apiUrl),

        headers: {

          "Content-Type":
          "application/json"

        },


        body: jsonEncode({

          "farmer_id":
          farmerId,


          "crop":
          cropController.text,


          "description":
          descriptionController.text,


          "quantity":
          int.parse(
            quantityController.text,
          ),


          "unit":
          "kg",


          "price_per_unit":
          double.parse(
            priceController.text,
          ),


          "region":
          regionController.text,


          "image_url":
          null

        }),

      );





      if(response.statusCode == 200 ||
          response.statusCode == 201){



        ScaffoldMessenger.of(context)
            .showSnackBar(

          const SnackBar(

            content:
            Text(
              "Product listed successfully 🌱",
            ),

          ),

        );



        Navigator.pop(context);



      } else {


        debugPrint(
          response.body,
        );


        ScaffoldMessenger.of(context)
            .showSnackBar(

          const SnackBar(

            content:
            Text(
              "Failed to create product",
            ),

          ),

        );


      }



    } catch(e){


      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(

          content:
          Text(
            "Error: $e",
          ),

        ),

      );


    }



    setState(() {

      loading = false;

    });


  }





  @override
  Widget build(BuildContext context) {


    return Scaffold(


      appBar: AppBar(

        title:
        const Text(
          "Sell Produce",
        ),

        backgroundColor:
        Colors.green,

        foregroundColor:
        Colors.white,

      ),




      body:

      SingleChildScrollView(

        padding:
        const EdgeInsets.all(20),


        child:
        Column(

          children: [


            TextField(

              controller:
              cropController,

              decoration:
              const InputDecoration(

                labelText:
                "Crop",

              ),

            ),



            TextField(

              controller:
              descriptionController,

              decoration:
              const InputDecoration(

                labelText:
                "Description",

              ),

            ),



            TextField(

              controller:
              quantityController,

              keyboardType:
              TextInputType.number,

              decoration:
              const InputDecoration(

                labelText:
                "Quantity",

              ),

            ),



            TextField(

              controller:
              priceController,

              keyboardType:
              TextInputType.number,

              decoration:
              const InputDecoration(

                labelText:
                "Price per kg",

              ),

            ),



            TextField(

              controller:
              regionController,

              decoration:
              const InputDecoration(

                labelText:
                "Region",

              ),

            ),



            const SizedBox(
              height:30,
            ),




            SizedBox(

              width:
              double.infinity,


              child:
              ElevatedButton(

                onPressed:
                loading
                ? null
                : createProduct,


                style:
                ElevatedButton.styleFrom(

                  backgroundColor:
                  Colors.green,

                ),


                child:

                loading

                ?

                const CircularProgressIndicator(
                  color: Colors.white,
                )


                :

                const Text(

                  "List Product",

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

}