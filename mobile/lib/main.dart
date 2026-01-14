import 'package:flutter/material.dart';
import 'dart:io' show Platform;

// Firebase Core paketini import et
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart'; // Firebase CLI ile oluşturulan dosya

import 'screens/mod_selection_screen.dart';
import 'screens/question_flow_screen.dart';
import 'screens/result_screen.dart';
import 'screens/stats_screen.dart';
import 'screens/test_history_screen.dart';
import 'screens/secret_panel.dart';
import 'services/model_sync.dart';
import 'services/local_storage.dart';

void main() async {
  // Flutter binding'lerinin hazır olduğundan emin ol
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase'i başlat
  try {
    if (Platform.isAndroid || Platform.isIOS) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    }
  } catch (e) {
    // Hata durumunda konsola yazdır (opsiyonel ama önerilir)
    debugPrint("Firebase başlatılamadı: $e");
  }

  await LocalStorage.init(); // offline kayıtlar için
  await ModelSync.checkAndUpdateModel(); // şimdilik model yoksa da sorun değil
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BurçMizaç Analizörü',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const ModSelectionScreen(),
        '/questionFlow': (context) => const QuestionFlowScreen(),
        '/resultScreen': (context) => const ResultScreen(),
        '/statsScreen': (context) => const StatsScreen(),
        '/history': (context) => const TestHistoryScreen(),
        '/secret': (context) => const SecretPanel(),
      },
    );
  }
}
