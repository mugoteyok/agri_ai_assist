import 'package:flutter/material.dart';

import '../services/history_service.dart';


class HistoryScreen extends StatefulWidget {

  const HistoryScreen({super.key});


  @override
  State<HistoryScreen> createState() => _HistoryScreenState();

}



class _HistoryScreenState extends State<HistoryScreen> {


  final HistoryService service = HistoryService();


  late Future<List<dynamic>> historyFuture;



  @override
  void initState() {

    super.initState();

    historyFuture = service.fetchHistory();

  }





  @override
  Widget build(BuildContext context) {


    return Scaffold(


      appBar: AppBar(

        title: const Text(
          "Disease History",
        ),

        backgroundColor: Colors.green,

        foregroundColor: Colors.white,

      ),




      body: FutureBuilder<List<dynamic>>(


        future: historyFuture,



        builder: (context, snapshot) {



          if(snapshot.connectionState ==
              ConnectionState.waiting) {


            return const Center(

              child: CircularProgressIndicator(),

            );


          }





          if(!snapshot.hasData ||
              snapshot.data!.isEmpty) {


            return const Center(

              child: Text(
                "No history found",
              ),

            );


          }





          final data = snapshot.data!;




          return ListView.builder(


            itemCount: data.length,



            itemBuilder: (context,index){


              final item = data[index];



              return Card(


                margin: const EdgeInsets.all(10),



                child: ListTile(


                  leading: const Icon(

                    Icons.grass,

                    color: Colors.green,

                  ),



                  title: Text(

                    item['crop'] ?? "Unknown Crop",

                  ),



                  subtitle: Column(


                    crossAxisAlignment:
                    CrossAxisAlignment.start,


                    children: [


                      Text(

                        "Disease: ${item['disease'] ?? 'Unknown'}",

                      ),



                      Text(

                        "Confidence: ${item['confidence'] ?? 'N/A'}",

                      ),



                      Text(

                        "Date: ${item['created_at'] ?? ''}",

                      ),


                    ],


                  ),



                  trailing: const Icon(

                    Icons.arrow_forward_ios,

                  ),



                ),


              );


            },


          );


        },


      ),


    );


  }


}