import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiClient {
  static const String baseUrl = "http://10.0.2.2:3000";

  static Future<Map<String, dynamic>> submitAnswers({
    required List<Map<String, dynamic>> answers,
    required String testType,
  }) async {
    final resp = await http.post(
      Uri.parse("$baseUrl/answers"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "user_id": null,
        "user_name": null,
        "location": null,
        "test_type": testType,
        "answers": answers,
      }),
    );

    if (resp.statusCode >= 400) {
      throw Exception("submitAnswers hata: ${resp.body}");
    }

    return jsonDecode(resp.body) as Map<String, dynamic>;
  }

  static Future<void> confirmPrediction({
    required String predictionId,
    required bool confirmed,
  }) async {
    final resp = await http.post(
      Uri.parse("$baseUrl/predictions/confirm"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "prediction_id": predictionId,
        "confirmed": confirmed,
      }),
    );

    if (resp.statusCode >= 400) {
      throw Exception("confirmPrediction hata: ${resp.body}");
    }
  }

  static Future<Map<String, dynamic>> getAccuracyStats() async {
    final resp = await http.get(Uri.parse("$baseUrl/stats"));
    if (resp.statusCode >= 400) {
      throw Exception("getAccuracyStats hata: ${resp.body}");
    }
    return jsonDecode(resp.body) as Map<String, dynamic>;
  }
}
