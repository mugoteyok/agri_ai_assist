import 'package:flutter/material.dart';

import '../services/wallet_service.dart';


class WalletScreen extends StatefulWidget {

  final String farmerId;


  const WalletScreen({
    super.key,
    required this.farmerId,
  });


  @override
  State<WalletScreen> createState() =>
      _WalletScreenState();

}



class _WalletScreenState extends State<WalletScreen> {


  final WalletService walletService =
      WalletService();


  double balance = 0;

  String currency = "UGX";


  bool loading = true;



  @override
  void initState() {

    super.initState();

    loadWallet();

  }




  Future<void> loadWallet() async {


    try {


      final wallet =
          await walletService.getWallet(
            widget.farmerId
          );


      setState(() {


        balance =
            double.parse(
              wallet["balance"].toString()
            );


        currency =
            wallet["currency"] ?? "UGX";


        loading = false;


      });



    } catch(e){


      debugPrint(
        "Wallet error: $e"
      );


      setState(() {

        loading=false;

      });


    }


  }




  @override
  Widget build(BuildContext context) {


    return Scaffold(


      appBar: AppBar(

        title:
        const Text(
          "Farmer Wallet",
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


      Center(


        child:

        Card(


          elevation:5,


          margin:
          const EdgeInsets.all(20),



          child:

          Padding(


            padding:
            const EdgeInsets.all(25),



            child:

            Column(


              mainAxisSize:
              MainAxisSize.min,



              children:[



                const Icon(

                  Icons.account_balance_wallet,

                  size:60,

                  color:Colors.green,

                ),




                const SizedBox(
                  height:20,
                ),




                const Text(

                  "Available Balance",

                  style:

                  TextStyle(

                    fontSize:18,

                  ),

                ),





                const SizedBox(
                  height:10,
                ),




                Text(

                  "$currency ${balance.toStringAsFixed(0)}",

                  style:

                  const TextStyle(

                    fontSize:30,

                    fontWeight:
                    FontWeight.bold,

                  ),

                ),



                const SizedBox(
                  height:20,
                ),




                ElevatedButton.icon(


                  icon:
                  const Icon(
                    Icons.money,
                  ),



                  label:
                  const Text(
                    "Withdraw",
                  ),



                  onPressed:(){


                    // Next phase:
                    // Mobile Money withdrawal


                  },


                )



              ],



            ),


          ),


        ),


      ),



    );


  }


}