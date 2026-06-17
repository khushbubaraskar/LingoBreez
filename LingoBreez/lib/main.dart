import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme/app_theme.dart';
import 'features/vocabulary/presentation/pages/vocabulary_page.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    // Allows the UI to still run (and show its error state on first
    // Firestore call) instead of a hard crash if Firebase hasn't been
    // configured yet — handy for quickly reviewing the UI in isolation.
    debugPrint('Firebase initialization failed: $e');
  }

  runApp(const ProviderScope(child: LingoBreezeApp()));
}

class LingoBreezeApp extends StatelessWidget {
  const LingoBreezeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LingoBreeze',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const VocabularyPage(),
    );
  }
}
