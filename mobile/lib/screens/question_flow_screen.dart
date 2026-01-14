import 'package:flutter/material.dart';
import '../services/api_client.dart';
import '../services/local_storage.dart';

class QuestionFlowScreen extends StatefulWidget {
  const QuestionFlowScreen({super.key});

  @override
  State<QuestionFlowScreen> createState() => _QuestionFlowScreenState();
}

class _QuestionFlowScreenState extends State<QuestionFlowScreen> {
  int currentIndex = 0;
  final List<Map<String, dynamic>> answers = [];

  final List<Map<String, String>> questions = [
    {"id": "Q001", "text": "Konuşurken ellerinizi çok kullanır mısınız?"},
    {"id": "Q002", "text": "Yalnız kalmak sizi rahatlatır mı?"},
    {"id": "Q003", "text": "Yeni ortamlara kolayca uyum sağlar mısınız?"},
    // ... 30 soru
  ];

  Future<void> _recordAnswer(String answer) async {
    answers.add({
      "id": questions[currentIndex]["id"],
      "answer": answer,
    });

    if (currentIndex < questions.length - 1) {
      setState(() {
        currentIndex++;
      });
    } else {
      // Test bitti: backend'e gönder + lokal kaydet
      final resp = await ApiClient.submitAnswers(
        answers: answers,
        testType: "Yükselen", // veya "Burç"
      );

      await LocalStorage.saveTestResult(
        answers: answers,
        predicted: resp["predicted"],
        testType: "Yükselen",
      );

      if (!mounted) return;
      Navigator.pushNamed(context, "/resultScreen", arguments: resp);
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentIndex]["text"] ?? "";
    return Scaffold(
      appBar: AppBar(title: const Text("SoruCevap Testi")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              "Soru ${currentIndex + 1}/${questions.length}",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            Text(
              question,
              style: const TextStyle(fontSize: 22),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () => _recordAnswer("E"),
              child: const Text("Evet"),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => _recordAnswer("H"),
              child: const Text("Hayır"),
            ),
          ],
        ),
      ),
    );
  }
}
