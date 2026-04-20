import 'package:flutter/material.dart';
import '../views/feed_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài 8: Pagination',
      theme: ThemeData(primarySwatch: Colors.blueGrey),
      home: const FeedScreen(),
    );
  }
}