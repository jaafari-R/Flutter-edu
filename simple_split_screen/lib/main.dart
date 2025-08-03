import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Split Screen',
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});
  
  @override
  Widget build(Object context) {
    return Scaffold(
      body: Column(
        children: [
          const Expanded(child: HalfScreen(text: "Part1", repeat: 30,)),
          const Expanded(child: HalfScreen(text: "Part2", repeat: -5,)), // this causes an error to apear on the screen
          const Expanded(child: HalfScreen(text: "Part3", repeat: 800,)),
        ],
      ),
    );
  }
}

class HalfScreen extends StatelessWidget {
  final String text;
  final int? repeat;

  const HalfScreen({super.key, required this.text, this.repeat});

  @override
  Widget build(Object context) {
    return ListView.builder(
      itemCount: repeat ?? 1,
      itemBuilder: (context, index) => Text(text)
    );
  }
}
