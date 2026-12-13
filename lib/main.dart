
import 'package:flutter/material.dart';

import 'views/home_page.dart';

void main() {
  runApp(const EmissionsStreamingApp());
}

class EmissionsStreamingApp extends StatelessWidget {
  const EmissionsStreamingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Émissions Streaming',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
