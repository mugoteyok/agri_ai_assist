import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'screens/splash_screen.dart';
import 'screens/welcome_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/root_screen.dart';


Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();


  await Supabase.initialize(

    url: 'https://xemhoptmlaxahdhfevuc.supabase.co',

    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InhlbWhvcHRtbGF4YWhkaGZldnVjIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODM1MjQxOTksImV4cCI6MjA5OTEwMDE5OX0.8KyzzdNYuITM2bTfDMzgX1U0ns94n1m-PQ2X1zNRreo',

  );


  runApp(const AgriAIAssistUG());

}




class AgriAIAssistUG extends StatelessWidget {

  const AgriAIAssistUG({super.key});



  @override
  Widget build(BuildContext context) {


    final session =
        Supabase.instance.client.auth.currentSession;



    return MaterialApp(


      debugShowCheckedModeBanner: false,


      title: 'Agri AI Assist UG',



      theme: ThemeData(


        colorSchemeSeed: Colors.green,


        useMaterial3: true,


      ),



      routes: {


        '/home': (context) => const RootScreen(),


        '/login': (context) => const LoginScreen(),


        '/register': (context) => const RegisterScreen(),


      },



      // Automatic login check

      home: session != null

          ? const RootScreen()

          : const SplashScreen(),


    );

  }

}