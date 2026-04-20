import 'package:flutter/material.dart';
import '../views/news_cache_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài 9: Cache API',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const NewsCacheScreen(),
    );
  }
}