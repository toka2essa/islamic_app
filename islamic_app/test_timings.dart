import "dart:convert";
import "package:http/http.dart" as http;
void main() async {
  var res = await http.get(Uri.parse("https://api.islamic.app/v1/timings/today?latitude=30.0444&longitude=31.2357&method=5"));
  var data = jsonDecode(res.body);
  print(jsonEncode(data['data']['timings']));
}
