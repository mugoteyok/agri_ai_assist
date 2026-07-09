import 'package:supabase_flutter/supabase_flutter.dart';


class AuthService {


  final SupabaseClient _supabase =
      Supabase.instance.client;



  // =========================
  // LOGIN FARMER
  // =========================

  Future<AuthResponse> loginFarmer({

    required String email,

    required String password,

  }) async {


    final response =
        await _supabase.auth.signInWithPassword(

      email: email,

      password: password,

    );


    return response;

  }





  // =========================
  // REGISTER FARMER
  // =========================

  Future<AuthResponse> registerFarmer({

    required String email,

    required String password,

    required String name,

    required String region,

    required String farmSize,

  }) async {



    // 1. Create Supabase Auth Account

    final authResponse =
        await _supabase.auth.signUp(

      email: email,

      password: password,

    );



    final user = authResponse.user;



    if(user == null){

      throw Exception(
        "Unable to create account",
      );

    }




    // 2. Create Farmer Profile

    try{


      await _supabase

          .from('profiles')

          .insert({

            'id': user.id,

            'name': name,

            'email': email,

            'region': region,

            'farm_size': farmSize,

          });



    }


    catch(e){


      throw Exception(

        "Account created but profile failed: $e",

      );


    }




    return authResponse;


  }







  // =========================
  // GET CURRENT FARMER
  // =========================

  User? getCurrentUser(){


    return _supabase.auth.currentUser;


  }






  // =========================
  // LOGOUT FARMER
  // =========================

  Future<void> logout() async {


    await _supabase.auth.signOut();


  }



}