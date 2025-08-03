import 'package:flutter/material.dart';
import 'package:quotes_fetcher/app/quote/quote_get.dart';

class QuoteApp extends StatelessWidget {
  const QuoteApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: QuoteGet(),
      theme: ThemeData.dark(),
    );
  }

  
}