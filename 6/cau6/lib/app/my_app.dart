import 'package:flutter/material.dart';
import '../views/search_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài 6: Search API',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const SearchScreen(),
    );
  }
}