import 'package:supabase_flutter/supabase_flutter.dart';


class HistoryService {


  final supabase = Supabase.instance.client;



  Future<List<dynamic>> fetchHistory() async {


    final response = await supabase

        .from('disease_history')

        .select()

        .order(
          'created_at',
          ascending: false,
        );


    return response;


  }


}