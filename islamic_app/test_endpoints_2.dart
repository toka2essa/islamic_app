import "dart:convert";
import "package:http/http.dart" as http;
void main() async {
  var res1 = await http.get(Uri.parse("https://api.islamic.app/v1/hadith/collections/nawawi/hadiths"));
  print("Hadith: ${res1.body}");

  var res2 = await http.get(Uri.parse("https://api.islamic.app/v1/resources/tafsirs"));
  print("Tafsirs: ${res2.body}");
}
