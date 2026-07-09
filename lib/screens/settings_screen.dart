import 'package:flutter/material.dart';


class SettingsScreen extends StatelessWidget {

  const SettingsScreen({super.key});


  @override
  Widget build(BuildContext context) {


    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Settings ⚙️",
        ),
      ),


      body: Column(

        children: [


          SwitchListTile(

            title: const Text(
              "Notifications",
            ),

            value: true,

            onChanged: (value){},

          ),



          ListTile(

            leading: const Icon(
              Icons.language,
            ),

            title: const Text(
              "Language",
            ),

            subtitle: const Text(
              "English",
            ),

          ),



          ListTile(

            leading: const Icon(
              Icons.lock,
            ),

            title: const Text(
              "Privacy",
            ),

          ),


        ],

      ),

    );

  }

}