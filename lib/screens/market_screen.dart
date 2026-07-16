import 'package:flutter/material.dart';

import '../services/market_service.dart';
import '../services/order_service.dart';

import 'add_product_screen.dart';



class MarketScreen extends StatefulWidget {


  const MarketScreen({super.key});


  @override
  State<MarketScreen> createState() =>
      _MarketScreenState();

}





class _MarketScreenState extends State<MarketScreen> {



  final MarketService marketService =
      MarketService();



  final OrderService orderService =
      OrderService();




  // Temporary Supabase test user ID

  static const String currentUserId =
      "4dd0b7c3-fcb9-4490-a4e4-79017c1c9489";





  List<dynamic> products = [];



  bool loading = true;







  @override
  void initState() {

    super.initState();

    fetchProducts();

  }









  // =====================================
  // LOAD MARKET PRODUCTS
  // =====================================


  Future<void> fetchProducts() async {


    try {


      print("Loading products...");



      final data =
          await marketService.getProducts();




      print("Products received from API:");
      print(data);



      print("BEFORE SETSTATE");
      print(data.length);




      setState(() {


        products =
            List<dynamic>.from(data);



        loading = false;


      });




      print("AFTER SETSTATE");
      print(products.length);



    } catch(e) {



      print("PRODUCT ERROR:");
      print(e);



      setState(() {

        loading = false;

      });



    }


  }









  // =====================================
  // OPEN ADD PRODUCT SCREEN
  // =====================================


  Future<void> openAddProduct() async {


    await Navigator.push(


      context,


      MaterialPageRoute(


        builder: (_) =>
        const AddProductScreen(),


      ),


    );



    fetchProducts();


  }









  // =====================================
  // BUY PRODUCT
  // =====================================


  Future<void> buyProduct(dynamic product) async {



    try {



      final response =

      await orderService.createOrder({



        "buyer_id":

        currentUserId,



        "product_id":

        product["id"],



        "quantity":

        1



      });





      ScaffoldMessenger.of(context)

          .showSnackBar(


        SnackBar(


          content:

          Text(

            "${product["crop"]} order created",

          ),


        ),


      );




      print(response);



    }


    catch(e){



      ScaffoldMessenger.of(context)

          .showSnackBar(


        SnackBar(


          content:

          Text(

            "Order failed: $e",

          ),


        ),


      );



    }


  }









  @override
  Widget build(BuildContext context) {


    return Scaffold(



      appBar: AppBar(


        title:

        const Text(

          "Marketplace",

        ),



        backgroundColor:

        Colors.green,



        foregroundColor:

        Colors.white,



        actions: [



          IconButton(


            icon:

            const Icon(

              Icons.add,

            ),



            tooltip:

            "Sell Produce",



            onPressed:

            openAddProduct,



          )


        ],


      ),









      body:




      loading



      ?



      const Center(

        child:

        CircularProgressIndicator(),

      )







      :

      products.isEmpty



      ?



      Center(


        child:

        Text(


          "Products count = ${products.length}",



          style:

          const TextStyle(

            fontSize:

            20,

          ),


        ),


      )







      :



      RefreshIndicator(



        onRefresh:

        fetchProducts,




        child:

        ListView.builder(



          itemCount:

          products.length,




          itemBuilder:

          (context,index){



            final item =

            products[index];





            return Card(



              margin:

              const EdgeInsets.symmetric(

                horizontal:12,

                vertical:8,

              ),



              elevation:

              3,




              child:

              ListTile(





                leading:

                const CircleAvatar(



                  backgroundColor:

                  Colors.green,



                  child:

                  Icon(

                    Icons.agriculture,

                    color:

                    Colors.white,

                  ),


                ),






                title:

                Text(


                  item["crop"] ?? "",


                  style:

                  const TextStyle(


                    fontWeight:

                    FontWeight.bold,



                    fontSize:

                    18,


                  ),


                ),







                subtitle:

                Column(



                  crossAxisAlignment:

                  CrossAxisAlignment.start,



                  children: [



                    const SizedBox(

                      height:8,

                    ),




                    Text(

                      item["description"] ?? "",

                    ),





                    Text(

                      "Quantity: ${item["quantity"]} ${item["unit"]}",

                    ),





                    Text(

                      "Price: UGX ${item["price_per_unit"]}/${item["unit"]}",

                    ),






                    Text(

                      "Region: ${item["region"]}",

                    ),





                    Text(

                      "Status: ${item["status"]}",

                    ),



                  ],



                ),








                trailing:


                ElevatedButton(



                  onPressed:


                  () => buyProduct(item),





                  style:

                  ElevatedButton.styleFrom(


                    backgroundColor:

                    Colors.green,


                  ),




                  child:

                  const Text(


                    "Buy",


                    style:

                    TextStyle(

                      color:

                      Colors.white,

                    ),


                  ),



                ),





              ),



            );



          },



        ),



      ),




    );


  }


}