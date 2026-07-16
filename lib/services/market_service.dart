import 'dart:convert';
import 'package:http/http.dart' as http;


class MarketService {


  static const String baseUrl =
      "https://agri-market-ai-api.onrender.com/api/marketplace/products";



  Future<List<dynamic>> getProducts() async {


    // DEBUG: confirms Flutter is using this file
    print("🔥 NEW MARKET SERVICE RUNNING");


    print("CALLING API:");
    print(baseUrl);



    final response = await http.get(

      Uri.parse(baseUrl),

    );



    print("STATUS:");
    print(response.statusCode);



    print("BODY:");
    print(response.body);




    if(response.statusCode == 200){


      final decoded = jsonDecode(response.body);



      print("DECODED TYPE:");
      print(decoded.runtimeType);



      if(decoded is List){


        print("PRODUCT COUNT FROM API:");
        print(decoded.length);


        return decoded;


      }


      else{


        throw Exception(

          "API did not return a list"

        );


      }


    }



    throw Exception(

      "API ERROR ${response.statusCode}"

    );


  }


}