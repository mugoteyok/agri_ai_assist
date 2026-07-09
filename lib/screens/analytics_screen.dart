import 'package:flutter/material.dart';


class AnalyticsScreen extends StatelessWidget {

  const AnalyticsScreen({super.key});


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Farm Analytics 📊",
        ),
      ),


      body: Padding(

        padding: const EdgeInsets.all(16),

        child: Column(

          children: [


            Card(

              child: ListTile(

                leading: const Icon(
                  Icons.health_and_safety,
                ),

                title: const Text(
                  "Crop Health",
                ),

                subtitle: const Text(
                  "85% Healthy",
                ),

              ),

            ),



            Card(

              child: ListTile(

                leading: const Icon(
                  Icons.bug_report,
                ),

                title: const Text(
                  "Disease Detection",

                ),

                subtitle: const Text(
                  "12 scans completed",

                ),

              ),

            ),



            Card(

              child: ListTile(

                leading: const Icon(
                  Icons.trending_up,
                ),

                title: const Text(
                  "Farm Performance",
                ),

                subtitle: const Text(
                  "Improving",
                ),

              ),

            ),


          ],

        ),

      ),

    );

  }

}