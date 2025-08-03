import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/quote.dart'; // adjust the path if needed

Future<Quote> fetchRandomQuote() async {
  final Uri url = Uri.parse('https://api.adviceslip.com/advice');

  final response = await http.get(url);

  if (response.statusCode == 200) {
    final data = json.decode(response.body);
    return Quote.fromJson(data);
  } else {
    throw Exception('Failed to load quote!');
  }
}