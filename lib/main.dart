import 'package:flutter/material.dart';
import 'screens/home_page.dart';
import 'screens/rdv_page.dart';
import 'screens/queue_page.dart';

void main() {
  runApp(const BaladiaFlowApp());
}

class BaladiaFlowApp extends StatelessWidget {
  const BaladiaFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BaladiaFlow',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const HomePage(),
      routes: {
        '/rdv': (context) => const RdvPage(),
        '/queue': (context) => const QueuePage(),
      },
    );
  }
}
