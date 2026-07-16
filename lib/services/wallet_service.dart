import 'dart:convert';

import 'package:http/http.dart' as http;



class WalletService {



  static const String baseUrl =

      "https://agri-market-ai-api.onrender.com/api/marketplace";






  // =====================================
  // GET FARMER WALLET
  // GET /api/marketplace/wallet/{farmer_id}
  // =====================================

  Future<Map<String, dynamic>> getWallet(

      String farmerId,

  ) async {



    final response = await http.get(


      Uri.parse(

        "$baseUrl/wallet/$farmerId",

      ),


    );





    if(response.statusCode == 200){


      return jsonDecode(

        response.body,

      );


    }



    throw Exception(

      "Failed to load wallet",

    );


  }








  // =====================================
  // GET FARMER TRANSACTIONS
  // GET /api/marketplace/transactions/{farmer_id}
  // =====================================

  Future<List<dynamic>> getTransactions(

      String farmerId,

  ) async {



    final response = await http.get(


      Uri.parse(

        "$baseUrl/transactions/$farmerId",

      ),


    );





    if(response.statusCode == 200){


      return jsonDecode(

        response.body,

      );


    }





    throw Exception(

      "Failed to load transactions",

    );


  }



}