import 'package:flutter/material.dart';
import '../services/api_client.dart';

class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key});

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  Map<String, dynamic>? stats;

  @override
  void initState() {
    super.initState();
    _fetchStats();
  }

  Future<void> _fetchStats() async {
    final resp = await ApiClient.getAccuracyStats();
    setState(() {
      stats = resp;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (stats == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final burc = stats!["BurçTahmini"];
    final yukselen = stats!["YükselenTahmini"];

    return Scaffold(
      appBar: AppBar(title: const Text("Tahmin İstatistikleri")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Burç Tahmini",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text("Toplam Test: ${burc["ToplamTest"]}"),
            Text("Doğru Tahmin: ${burc["DoğruTahmin"]}"),
            Text("Doğruluk Oranı: ${burc["DoğrulukOranı"]}"),
            const SizedBox(height: 30),
            const Text(
              "Yükselen Tahmini",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text("Toplam Test: ${yukselen["ToplamTest"]}"),
            Text("Doğru Tahmin: ${yukselen["DoğruTahmin"]}"),
            Text("Doğruluk Oranı: ${yukselen["DoğrulukOranı"]}"),
          ],
        ),
      ),
    );
  }
}
