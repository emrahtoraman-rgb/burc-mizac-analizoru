import 'package:flutter/material.dart';
import '../services/api_client.dart';
import '../services/local_storage.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  Future<void> _confirm(
    BuildContext context,
    Map<String, dynamic> result,
    bool confirmed,
  ) async {
    final predictionId = result["prediction_id"]; // backend buna id ekleyebilir
    if (predictionId != null) {
      await ApiClient.confirmPrediction(
        predictionId: predictionId,
        confirmed: confirmed,
      );
      await LocalStorage.updateLastTestConfirmed(confirmed);
    }
    if (context.mounted) {
      Navigator.pushNamed(context, "/statsScreen");
    }
  }

  @override
  Widget build(BuildContext context) {
    final result =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final predicted = result["predicted"];
    final confidence = result["confidence"];
    final top3 = (result["top3"] as List<dynamic>? ?? []);

    return Scaffold(
      appBar: AppBar(title: const Text("Tahmin Sonucu")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              "Tahminimiz: $predicted",
              style: const TextStyle(fontSize: 24),
            ),
            Text(
              "Güven: $confidence",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            const Text(
              "En Yakın 3 Burç:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ...top3.map(
              (b) => Text(
                "${b["burc"]} – ${b["score"]}% (${b["confidence"]})",
              ),
            ),
            const Spacer(),
            const Text(
              "Bu tahmin doğru mu?",
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => _confirm(context, result, true),
                  child: const Text("Evet"),
                ),
                ElevatedButton(
                  onPressed: () => _confirm(context, result, false),
                  child: const Text("Hayır"),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
