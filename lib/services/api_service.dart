import 'dart:io';
import 'dart:convert';

import 'package:http/http.dart' as http;



class ApiService {


  static const String baseUrl =
      "https://agri-ai-assist-api.onrender.com/api";





  static Future<Map<String, dynamic>> detectDisease(
      File image
  ) async {



    final request = http.MultipartRequest(

      "POST",

      Uri.parse(
        "$baseUrl/detect-disease",
      ),

    );



    request.files.add(

      await http.MultipartFile.fromPath(

        "image",

        image.path,

      ),

    );



    final response = await request.send();



    final responseBody =
        await response.stream.bytesToString();



    if(response.statusCode == 200){


      return jsonDecode(responseBody);


    } else {


      throw Exception(

        "Disease detection failed: ${response.statusCode}\n$responseBody"

      );


    }


  }


}