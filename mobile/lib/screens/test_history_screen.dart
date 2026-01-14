import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class TestHistoryScreen extends StatefulWidget {
  const TestHistoryScreen({super.key});

  @override
  State<TestHistoryScreen> createState() => _TestHistoryScreenState();
}

class _TestHistoryScreenState extends State<TestHistoryScreen> {
  List<Map<String, dynamic>> history = [];

  @override
  void initState() {
    super.initState();
    _fetchHistory();
  }

  Future<void> _fetchHistory() async {
    // Lokal kayıtları çek (Windows desktop için)
    try {
      final box = Hive.box('tests');
      final List<Map<String, dynamic>> localHistory = [];

      for (final key in box.keys) {
        final data = Map<String, dynamic>.from(box.get(key) as Map);
        localHistory.add(data);
      }

      setState(() {
        history = localHistory.reversed.toList(); // En yeni önce
      });
    } catch (e) {
      print('Test geçmişi yüklenemedi: $e');
      setState(() {
        history = [];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Test Geçmişi")),
      body: ListView.builder(
        itemCount: history.length,
        itemBuilder: (context, index) {
          final item = history[index];

          final testType = item["test_type"] ?? "Bilinmiyor";
          final predicted = item["predicted"] ?? "?";
          final timestamp = item["timestamp"] ?? "-";
          final location = item["location"] ?? "Bilinmiyor";
          final confirmed = item["confirmed"];

          String confirmationText;
          if (confirmed == true) {
            confirmationText = "Evet";
          } else if (confirmed == false) {
            confirmationText = "Hayır";
          } else {
            confirmationText = "Onaysız";
          }

          return ListTile(
            title: Text("$testType – $predicted"),
            subtitle: Text(
              "Tarih: $timestamp\n"
              "Doğruluk: $confirmationText\n"
              "Konum: $location",
            ),
          );
        },
      ),
    );
  }
}
