import 'package:flutter/material.dart';

import '../services/wallet_service.dart';



class PaymentsScreen extends StatefulWidget {


  final String farmerId;



  const PaymentsScreen({

    super.key,

    required this.farmerId,

  });



  @override
  State<PaymentsScreen> createState() =>
      _PaymentsScreenState();


}







class _PaymentsScreenState extends State<PaymentsScreen> {



  final WalletService walletService =
      WalletService();




  double balance = 0;


  String currency = "UGX";


  bool loading = true;



  List<dynamic> transactions = [];









  @override
  void initState(){

    super.initState();

    loadPayments();

  }









  Future<void> loadPayments() async {


    debugPrint(
      "========== PAYMENTS DEBUG =========="
    );


    debugPrint(
      "FARMER ID SENT: ${widget.farmerId}"
    );



    try{


      setState((){

        loading = true;

      });





      final wallet = await walletService.getWallet(

        widget.farmerId,

      );



      debugPrint(
        "WALLET RESPONSE: $wallet"
      );







      final history = await walletService.getTransactions(

        widget.farmerId,

      );



      debugPrint(
        "TRANSACTIONS RESPONSE: $history"
      );








      setState((){



        balance = double.tryParse(

          wallet["balance"].toString(),

        ) ?? 0;





        currency = wallet["currency"] ?? "UGX";





        transactions = history;





        loading = false;



      });






    }

    catch(e){



      debugPrint(

        "Payments error: $e",

      );



      setState((){

        loading = false;

      });



    }



  }















  @override
  Widget build(BuildContext context){



    return Scaffold(



      appBar: AppBar(



        title: const Text(

          "Payments 💰",

        ),



        backgroundColor: Colors.green,

        foregroundColor: Colors.white,



        actions: [



          IconButton(


            icon: const Icon(

              Icons.refresh,

            ),



            onPressed: loadPayments,


          )


        ],


      ),







      body:



      loading



      ? const Center(

          child:CircularProgressIndicator(),

        )



      : Padding(



          padding:

          const EdgeInsets.all(20),





          child: Column(





            children:[







              Card(



                elevation:5,



                child:Padding(



                  padding:

                  const EdgeInsets.all(20),





                  child:Column(





                    children:[





                      const Icon(



                        Icons.account_balance_wallet,



                        size:50,



                        color:Colors.green,



                      ),





                      const SizedBox(



                        height:15,



                      ),





                      const Text(



                        "Wallet Balance",



                        style:TextStyle(



                          fontSize:18,



                        ),



                      ),







                      const SizedBox(



                        height:10,



                      ),







                      Text(



                        "$currency ${balance.toStringAsFixed(0)}",





                        style:const TextStyle(



                          fontSize:30,



                          fontWeight:

                          FontWeight.bold,



                        ),



                      ),





                    ],



                  ),



                ),



              ),












              const SizedBox(



                height:20,



              ),










              const Align(



                alignment:

                Alignment.centerLeft,



                child:Text(



                  "Transactions",



                  style:TextStyle(



                    fontSize:20,



                    fontWeight:

                    FontWeight.bold,



                  ),



                ),



              ),











              const SizedBox(



                height:10,



              ),










              Expanded(





                child:



                transactions.isEmpty





                ? const Center(



                    child:Text(



                      "No transactions yet",



                    ),



                  )





                : ListView.builder(





                    itemCount:

                    transactions.length,









                    itemBuilder:(context,index){





                      final tx = transactions[index];








                      return Card(





                        child:ListTile(





                          leading:

                          const Icon(



                            Icons.shopping_cart,



                            color:Colors.green,



                          ),











                          title:Text(





                            tx["type"]

                            .toString()

                            .toUpperCase(),











                          ),











                          subtitle:Column(



                            crossAxisAlignment:

                            CrossAxisAlignment.start,



                            children:[





                              Text(



                                tx["created_at"]

                                .toString(),



                              ),





                              Text(



                                "Status: ${tx["status"] ?? "completed"}",



                              ),





                            ],



                          ),











                          trailing:Text(





                            "UGX ${tx["amount"] ?? 0}",







                            style:const TextStyle(





                              fontWeight:

                              FontWeight.bold,



                            ),



                          ),





                        ),





                      );




                    },



                  ),



              ),











              SizedBox(





                width:

                double.infinity,





                height:50,





                child:ElevatedButton.icon(





                  icon:

                  const Icon(

                    Icons.money,

                  ),







                  label:

                  const Text(

                    "Withdraw Money",

                  ),







                  onPressed:(){





                    // Mobile Money withdrawal



                  },







                  style:

                  ElevatedButton.styleFrom(





                    backgroundColor:

                    Colors.green,





                    foregroundColor:

                    Colors.white,





                  ),







                ),





              )







            ],





          ),



      ),



    );



  }



}