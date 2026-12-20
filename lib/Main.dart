import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const SRApp());
}

class SRApp extends StatelessWidget {
  const SRApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SR Esports',
      theme: ThemeData.dark(useMaterial3: true).copyWith(
        scaffoldBackgroundColor: const Color(0xFF0A0E0C),
        primaryColor: const Color(0xFF00E676),
      ),
      home: const Scaffold(
        body: Center(child: Text('SR Esports')),
    );
  }
}
