import 'package:flutter/material.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../services/api_client.dart';

class SecretPanel extends StatefulWidget {
  const SecretPanel({super.key});

  @override
  State<SecretPanel> createState() => _SecretPanelState();
}

class _SecretPanelState extends State<SecretPanel> {
  final TextEditingController _nameController = TextEditingController();
  List<Map<String, dynamic>> records = [];
  bool unlocked = false;
  bool isLoading = false;

  // Bu hash değeri, gerçek ismin hash'i olacak; build-time'da üretip buraya yapıştırırsın.
  static const String _storedAdminHash = "<BURAYA_SHA256_HASH_GELECEK>";

  Future<void> _tryUnlock() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;

    final bytes = utf8.encode(name);
    final digest = sha256.convert(bytes).toString();

    if (digest != _storedAdminHash) {
      setState(() {
        unlocked = false;
        records = [];
      });
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      // Backend API'den kayıtları çek
      final resp = await http.get(
        Uri.parse("${ApiClient.baseUrl}/predictions/admin/all"),
      );

      if (resp.statusCode == 200) {
        final data = jsonDecode(resp.body) as List<dynamic>;
        setState(() {
          unlocked = true;
          records = data.cast<Map<String, dynamic>>();
        });
      } else {
        setState(() {
          unlocked = false;
          records = [];
        });
      }
    } catch (e) {
      setState(() {
        unlocked = false;
        records = [];
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Gizli Panel")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Gizli anahtar ismi",
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _tryUnlock,
              child: const Text("Girişi Dene"),
            ),
            const SizedBox(height: 20),
            if (isLoading) const CircularProgressIndicator(),
            if (!unlocked && !isLoading)
              const Text("Erişim yok veya yanlış anahtar."),
            if (unlocked)
              Expanded(
                child: ListView.builder(
                  itemCount: records.length,
                  itemBuilder: (context, index) {
                    final item = records[index];
                    return ListTile(
                      title: Text(
                          "${item["test_type"]} – ${item["predicted"] ?? "?"}"),
                      subtitle: Text(
                        "Doğruluk: ${item["confirmed"] == true ? "Evet" : item["confirmed"] == false ? "Hayır" : "Onaysız"}\n"
                        "Tarih: ${item["timestamp"]}",
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
