import 'package:flutter/material.dart';
import '../services/ai_service.dart';

class AiScreen extends StatefulWidget {
  const AiScreen({super.key});

  @override
  State<AiScreen> createState() => _AiScreenState();
}

class _AiScreenState extends State<AiScreen> {
  final TextEditingController controller = TextEditingController();

  String result = "";
  bool loading = false;

  Future<void> askAI() async {
    if (controller.text.trim().isEmpty) {
      setState(() {
        result = "Please enter a farming question.";
      });
      return;
    }

    setState(() {
      loading = true;
      result = "";
    });

    try {
      final answer = await AiService.askQuestion(controller.text);

      setState(() {
        loading = false;
        result = answer;
      });
    } catch (e) {
      setState(() {
        loading = false;
        result = "Error connecting to AI service:\n$e";
      });
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Agri AI Assistant"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: "Example: My coffee leaves are yellow",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: loading ? null : askAI,
                child: const Text("ASK AI"),
              ),
            ),

            const SizedBox(height: 20),

            if (loading)
              const CircularProgressIndicator(),

            const SizedBox(height: 20),

            Expanded(
              child: SingleChildScrollView(
                child: SelectableText(
                  result,
                  style: const TextStyle(
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}