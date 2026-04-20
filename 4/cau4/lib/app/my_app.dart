import 'package:flutter/material.dart';
import '../views/update_profile_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài 4: Update API',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const UpdateProfileScreen(),
    );
  }
}