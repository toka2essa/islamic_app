import "dart:convert";
import "package:http/http.dart" as http;
void main() async {
  var res = await http.get(Uri.parse("https://api.islamic.app/v1/verses/by_chapter/2?fields=text_uthmani"));
  var data = jsonDecode(res.body);
  var verses = data['data']['verses'] as List;
  print("Count: ${verses.length}");
  print("V1: ${jsonEncode(verses[0])}");
  print("V2: ${jsonEncode(verses[1])}");
}
