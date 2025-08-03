import 'package:flutter/material.dart';
import 'package:quotes_fetcher/apis/quote_api.dart';
import 'package:quotes_fetcher/app/quote/quote_view.dart';
import 'package:quotes_fetcher/models/quote.dart';

class QuoteGet extends StatelessWidget {
  const QuoteGet({super.key});

  generateQuote(BuildContext context) async {
    try {
      final Quote quote = await fetchRandomQuote();
      // print('${quote.advice}');
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => QuoteDisplay(quote: quote.advice),
        ),
      );
    }
    catch(err) {
      print(err);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to fetch quote')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {generateQuote(context);},
          child: Text("Generate a Quote.")
        ),  
      ),
    );
  }
}