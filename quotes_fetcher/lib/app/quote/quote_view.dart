import 'package:flutter/material.dart';

class QuoteDisplay extends StatelessWidget {
  final String quote;

  const QuoteDisplay({super.key, required this.quote});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Your Quote")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text(
            quote,
            style: const TextStyle(fontSize: 24),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}