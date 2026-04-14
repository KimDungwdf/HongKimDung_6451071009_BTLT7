import 'package:flutter/material.dart';
import '../views/product_detail_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài 2: Product Detail',
      theme: ThemeData(primarySwatch: Colors.orange),
      home: const ProductDetailScreen(),
    );
  }
}