import 'package:supabase_flutter/supabase_flutter.dart';


class ProfileService {

  final SupabaseClient supabase =
      Supabase.instance.client;



  Future<Map<String, dynamic>?> getProfile() async {


    final user = supabase.auth.currentUser;


    if (user == null) {

      return null;

    }



    final response = await supabase

        .from('profiles')

        .select()

        .eq('id', user.id)

        .single();



    return response;


  }



  Future<void> logout() async {

    await supabase.auth.signOut();

  }


}