import 'package:birds/bird_list_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const Birds());
}

class Birds extends StatelessWidget {
  const Birds({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bird Paradise',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const BirdListScreen(),
    );
  }
}
