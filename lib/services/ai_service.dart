import 'dart:convert';
import 'package:http/http.dart' as http;

class AiService {
  static const String baseUrl =
      "https://agri-ai-assist-api.onrender.com/api";

  static Future<String> askQuestion(String question) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/ask-ai"),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "question": question,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        return data["answer"] ??
            "No answer returned.";
      }

      return "Server error (${response.statusCode})\n${response.body}";
    } catch (e) {
      return "Connection error:\n$e";
    }
  }
}