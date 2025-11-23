import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Using a free quote API for demo purposes
  static const String _quoteApiUrl = 'https://api.quotable.io/random';

  Future<String> fetchQuoteOfTheDay() async {
    try {
      final response = await http.get(Uri.parse(_quoteApiUrl));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return '${data['content']} - ${data['author']}';
      } else {
        return 'Could not fetch quote today.';
      }
    } catch (e) {
      return 'Error: Unable to connect to the internet.';
    }
  }
}
