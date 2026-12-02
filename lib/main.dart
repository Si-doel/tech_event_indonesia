import 'package:flutter/material.dart';

import 'presentation/screens/home_screen.dart';

import 'package:provider/provider.dart';

import 'presentation/providers/post_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => PostProvider(),
      child: const TechEventApp(),
    ),
  );
}

class TechEventApp extends StatelessWidget {
  const TechEventApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TechEvent Indonesia',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6558D3)),
      ),
      home: const HomeScreen(),
    );
  }
}
