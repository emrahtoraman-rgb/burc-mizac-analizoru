import 'package:hive_flutter/hive_flutter.dart';

class LocalStorage {
  static const String _boxName = "tests";

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(_boxName);
  }

  static Future<void> saveTestResult({
    required List<Map<String, dynamic>> answers,
    required String predicted,
    required String testType,
  }) async {
    final box = Hive.box(_boxName);
    await box.add({
      "answers": answers,
      "predicted": predicted,
      "test_type": testType,
      "timestamp": DateTime.now().toIso8601String(),
      "isSynced": false,
      "confirmed": null,
    });
  }

  static Future<void> updateLastTestConfirmed(bool confirmed) async {
    final box = Hive.box(_boxName);
    if (box.isEmpty) return;
    final key = box.keys.last;
    final data = Map<String, dynamic>.from(box.get(key));
    data["confirmed"] = confirmed;
    await box.put(key, data);
  }

  static Future<List<Map<String, dynamic>>> getUnsyncedRecords() async {
    final box = Hive.box(_boxName);
    final List<Map<String, dynamic>> out = [];
    for (final key in box.keys) {
      final data = Map<String, dynamic>.from(box.get(key));
      if (data["isSynced"] == false) {
        out.add({...data, "localKey": key});
      }
    }
    return out;
  }

  static Future<void> markAsSynced(dynamic localKey) async {
    final box = Hive.box(_boxName);
    final data = Map<String, dynamic>.from(box.get(localKey));
    data["isSynced"] = true;
    await box.put(localKey, data);
  }
}
