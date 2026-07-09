import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


class MarketScreen extends StatefulWidget {

  const MarketScreen({super.key});


  @override
  State<MarketScreen> createState() => _MarketScreenState();

}



class _MarketScreenState extends State<MarketScreen> {


  List<dynamic> prices = [];

  bool loading = true;



  @override
  void initState() {

    super.initState();

    fetchMarketPrices();

  }





  Future<void> fetchMarketPrices() async {


    try {


      final response = await Supabase
          .instance
          .client
          .from('market_prices')
          .select()
          .order(
            'created_at',
            ascending: false,
          );



      setState(() {

        prices = response;

        loading = false;

      });



    } catch(e) {


      setState(() {

        loading = false;

      });


      print(
        "Market error: $e",
      );


    }


  }





  @override
  Widget build(BuildContext context) {


    return Scaffold(


      appBar: AppBar(

        title:
        const Text(
          "Market Prices 💰",
        ),


        backgroundColor:
        Colors.green,


        foregroundColor:
        Colors.white,

      ),





      body:


      loading

      ?

      const Center(

        child:
        CircularProgressIndicator(),

      )



      :


      prices.isEmpty


      ?

      const Center(

        child:
        Text(
          "No market data available",
        ),

      )



      :


      ListView.builder(


        itemCount:
        prices.length,



        itemBuilder:
        (context,index){


          final item =
          prices[index];



          return Card(


            margin:
            const EdgeInsets.symmetric(

              horizontal:12,

              vertical:6,

            ),



            child:
            ListTile(


              leading:
              const Icon(

                Icons.trending_up,

                color:
                Colors.green,

              ),



              title:
              Text(

                item['crop'] ?? '',

                style:
                const TextStyle(

                  fontWeight:
                  FontWeight.bold,

                ),

              ),



              subtitle:
              Text(

                "District: ${item['district']}\n"

                "Price: UGX ${item['price']}\n"

                "Date: ${item['date_recorded']}",

              ),



            ),


          );


        },


      ),


    );


  }


}