import 'package:http/http.dart' as http;
import 'dart:convert';

void main() async {
  try {
    final client = http.Client();
    final path = 'https://api.islamic.app/v1/verses/by_chapter/2';
    final queryParameters = {'fields': 'text_uthmani'};
    final uri = Uri.parse(path).replace(queryParameters: queryParameters);
    
    print('Fetching from: $uri');
    final response = await client.get(uri);
    
    print('Status: ${response.statusCode}');
    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final verses = decoded['data']['verses'] as List;
      print('Verses count: ${verses.length}');
      print('First verse: ${verses[0]}');
    } else {
      print('Failed: ${response.body}');
    }
  } catch (e) {
    print('Exception: $e');
  }
}
