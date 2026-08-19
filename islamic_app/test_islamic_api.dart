import "dart:convert";
import "package:http/http.dart" as http;
void main() async {
  var res = await http.get(Uri.parse("https://api.islamic.app/v1/verses/by_chapter/1?fields=text_uthmani"));
  var data = jsonDecode(res.body);
  print(jsonEncode(data));
}
