import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'theme/sr_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const SrEsportApp());
}

class SrEsportApp extends StatelessWidget {
  const SrEsportApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SR Esports',
      debugShowCheckedModeBanner: false,
      theme: SrTheme.darkTheme,
      home: const Scaffold(
        body: Center(
          child: Text('SR Esports Ready'),
        ),
      ),
    );
  }
}
