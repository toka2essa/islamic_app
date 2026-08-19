import 'package:http/http.dart' as http;
import 'dart:convert';

void main() async {
  try {
    final client = http.Client();
    final path = 'https://api.islamic.app/v1/verses/by_chapter/1';
    final queryParameters = {'fields': 'text_uthmani'};
    final uri = Uri.parse(path).replace(queryParameters: queryParameters);
    
    final response = await client.get(uri);
    
    if (response.statusCode == 200) {
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      final verses = decoded['verses'] ?? decoded['data']?['verses'] as List;
      for (int i = 0; i < 3; i++) {
        print('Verse $i: ${verses[i]['verse_key']} - ${verses[i]['text_uthmani']}');
      }
    }
  } catch (e) {
    print('Exception: $e');
  }
}
