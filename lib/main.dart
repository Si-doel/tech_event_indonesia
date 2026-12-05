import 'package:flutter/material.dart';

import 'presentation/screens/home_screen.dart';

import 'package:provider/provider.dart';

import 'data/datasources/post_local_data_source.dart';
import 'data/datasources/post_remote_data_source.dart';
import 'data/repositories/post_repository_impl.dart';
import 'presentation/providers/post_provider.dart';

void main() {
  final localDataSource = PostLocalDataSource();
  final repository = PostRepositoryImpl(
    remote: PostRemoteDataSource(),
    local: localDataSource,
  );

  runApp(
    ChangeNotifierProvider(
      create: (_) =>
          PostProvider(repository: repository, localDataSource: localDataSource)
            ..initialize(),
      child: const SmartCatalogApp(),
    ),
  );
}

class SmartCatalogApp extends StatelessWidget {
  const SmartCatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SmartCatalog',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6558D3)),
      ),
      home: const HomeScreen(),
    );
  }
}
