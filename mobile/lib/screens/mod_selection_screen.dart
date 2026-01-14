import 'package:flutter/material.dart';

class ModSelectionScreen extends StatelessWidget {
  const ModSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("BurçMizaç Analizörü")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Lütfen bir mod seçin:",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              icon: const Icon(Icons.quiz),
              label: const Text("🧠 SoruCevap Modu"),
              onPressed: () {
                Navigator.pushNamed(context, "/questionFlow");
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.bar_chart),
              label: const Text("📊 İstatistikler"),
              onPressed: () {
                Navigator.pushNamed(context, "/statsScreen");
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.history),
              label: const Text("📂 Test Geçmişim"),
              onPressed: () {
                Navigator.pushNamed(context, "/history");
              },
            ),
          ],
        ),
      ),
    );
  }
}
