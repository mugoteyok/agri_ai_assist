import 'dart:io';

import 'package:flutter/material.dart';

import '../services/api_service.dart';
import '../services/image_service.dart';


class DiseaseDetectionScreen extends StatefulWidget {

  const DiseaseDetectionScreen({super.key});


  @override
  State<DiseaseDetectionScreen> createState() =>
      _DiseaseDetectionScreenState();

}



class _DiseaseDetectionScreenState
    extends State<DiseaseDetectionScreen> {


  File? image;

  bool loading = false;

  Map<String, dynamic>? result;


  final ImageService imageService = ImageService();



  Future<void> pickGallery() async {

    final img = await imageService.pickFromGallery();

    if (img != null) {

      setState(() {

        image = img;

      });

    }

  }



  Future<void> pickCamera() async {

    final img = await imageService.captureFromCamera();


    if (img != null) {

      setState(() {

        image = img;

      });

    }

  }



  Future<void> analyzeImage() async {


    if (image == null) return;


    setState(() {

      loading = true;

      result = null;

    });



    final res =
        await ApiService.detectDisease(image!);



    setState(() {

      result = res;

      loading = false;

    });


  }



  @override
  Widget build(BuildContext context) {


    final diagnosis = result?['diagnosis'];

    final kb = result?['knowledge_base'];



    return Scaffold(


      appBar: AppBar(

        title: const Text(
          "Crop Disease Detection",
        ),

      ),



      body: Padding(

        padding: const EdgeInsets.all(16),


        child: Column(


          children: [



            if (image != null)

              Image.file(

                image!,

                height: 200,

              ),



            const SizedBox(height:20),



            Row(

              mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly,


              children: [


                ElevatedButton(

                  onPressed: pickCamera,

                  child: const Text(
                    "Camera",
                  ),

                ),



                ElevatedButton(

                  onPressed: pickGallery,

                  child: const Text(
                    "Gallery",
                  ),

                ),


              ],

            ),




            const SizedBox(height:20),



            ElevatedButton(

              onPressed: analyzeImage,

              child: const Text(
                "Detect Disease",
              ),

            ),




            const SizedBox(height:20),




            if (loading)

              const CircularProgressIndicator(),




            if (diagnosis != null) ...[


              const Text(

                "AI Diagnosis",

                style: TextStyle(

                  fontWeight: FontWeight.bold,

                ),

              ),



              Text(

                diagnosis.toString(),

              ),


            ],




            const SizedBox(height:20),




            if (kb != null)


              Expanded(

                child: ListView.builder(

                  itemCount: kb.length,


                  itemBuilder:(context,index){


                    final item = kb[index];


                    return Card(

                      child: ListTile(

                        title: Text(

                          item['topic'] ?? "",

                        ),


                        subtitle: Text(

                          item['recommendations'] ?? "",

                        ),


                      ),

                    );


                  },

                ),

              )



          ],


        ),

      ),

    );


  }


}