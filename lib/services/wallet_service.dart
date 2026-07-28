import 'dart:convert';

import 'package:http/http.dart' as http;

class WalletService {
  static const String baseUrl =
      "https://agri-market-ai-api.onrender.com/api/marketplace";

  // =====================================
  // GET FARMER WALLET
  // GET /api/marketplace/wallet/{farmer_id}
  // =====================================

  Future<Map<String, dynamic>> getWallet(String farmerId) async {
    final response = await http.get(Uri.parse("$baseUrl/wallet/$farmerId"));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    throw Exception("Failed to load wallet");
  }

  // =====================================
  // GET FARMER TRANSACTIONS
  // GET /api/marketplace/transactions/{farmer_id}
  // =====================================

  Future<List<dynamic>> getTransactions(String farmerId) async {
    final response = await http.get(
      Uri.parse("$baseUrl/transactions/$farmerId"),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    throw Exception("Failed to load transactions");
  }

  // =====================================
  // WITHDRAW MONEY
  // POST /api/marketplace/wallet/withdraw
  // =====================================

  Future<void> withdrawMoney({
    required String farmerId,

    required double amount,

    required String mobileNumber,

    required String network,
  }) async {
    final response = await http.post(
      Uri.parse("$baseUrl/wallet/withdraw"),

      headers: {"Content-Type": "application/json"},

      body: jsonEncode({
        "farmer_id": farmerId,

        "amount": amount,

        "mobile_number": mobileNumber,

        "network": network,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception("Withdrawal request failed");
    }
  }
}
