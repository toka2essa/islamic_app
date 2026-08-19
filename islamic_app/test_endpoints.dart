import "dart:convert";
import "package:http/http.dart" as http;
void main() async {
  // Test Asma al-Husna
  var res1 = await http.get(Uri.parse("https://api.islamic.app/v1/asma-al-husna"));
  print("Asma: ${jsonDecode(res1.body)['data'].length} items. First: ${jsonEncode(jsonDecode(res1.body)['data'][0])}");

  // Test Chapters
  var res2 = await http.get(Uri.parse("https://api.islamic.app/v1/chapters"));
  print("Chapters: ${jsonDecode(res2.body)['chapters']?.length ?? jsonDecode(res2.body)['data']?['chapters']?.length ?? 'None'}. First: ${jsonEncode(jsonDecode(res2.body)['chapters']?[0] ?? jsonDecode(res2.body)['data']?['chapters']?[0])}");

  // Test Dhikr
  var res3 = await http.get(Uri.parse("https://api.islamic.app/v1/dhikr"));
  print("Dhikr: ${jsonDecode(res3.body)['data']?.length ?? 'None'} items. First: ${jsonEncode(jsonDecode(res3.body)['data']?[0])}");

  // Test Audio Reciters
  var res4 = await http.get(Uri.parse("https://api.islamic.app/v1/audio/reciters"));
  print("Reciters: ${jsonDecode(res4.body)['data']?.length ?? jsonDecode(res4.body)['reciters']?.length ?? 'None'} items.");
}
