import "dart:convert";
import "package:http/http.dart" as http;
void main() async {
  // Test Dhikr
  var res3 = await http.get(Uri.parse("https://api.islamic.app/v1/dhikr"));
  var dhikrData = jsonDecode(res3.body);
  print("Dhikr keys: ${(dhikrData['data'] as Map).keys.toList()}");
}
