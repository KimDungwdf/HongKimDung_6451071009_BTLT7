import 'package:flutter/material.dart';
import '../views/news_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài 7: Pull to Refresh',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const NewsScreen(),
    );
  }
}