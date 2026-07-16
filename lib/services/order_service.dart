import 'dart:convert';

import 'package:http/http.dart' as http;



class OrderService {


static const String baseUrl =
"https://agri-market-ai-api.onrender.com/api/marketplace";



Future createOrder(

Map<String,dynamic> order

) async {


final response =
await http.post(

Uri.parse(
"$baseUrl/orders"
),


headers: {

"Content-Type":
"application/json"

},


body:
jsonEncode(order)

);



if(response.statusCode==200){

return jsonDecode(
response.body
);

}


throw Exception(
"Order failed"
);


}


}