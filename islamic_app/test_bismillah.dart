import "dart:convert";
import "package:http/http.dart" as http;
void main() async {
  var res = await http.get(Uri.parse("https://api.alquran.cloud/v1/surah/2"));
  var data = jsonDecode(res.body);
  var text = data["data"]["ayahs"][0]["text"];
  print("ORIGINAL TEXT:");
  print(text);

  // Test the clean method
  final bismillahPattern = RegExp(
    r'^[\s\uFEFF\u200B-\u200F]*'
    r'(بِسْمِ|بسم|بِسمِ|بِسۡمِ)[\s\u200B-\u200F]+'
    r'(ٱللَّهِ|اللَّهِ|اللهِ|الله|اللّهِ|ٱللَّه|اللَّه)[\s\u200B-\u200F]+'
    r'(ٱلرَّحْمَـٰنِ|الرَّحْمَٰنِ|الرَّحۡمَـٰنِ|الرَّحْمَنِ|الرحمن)[\s\u200B-\u200F]+'
    r'(ٱلرَّحِيمِ|الرَّحِيمِ|ٱلرَّحِیمِ|الرحِيمِ|الرحیم|الرحيم)[\s\u200B-\u200F]*',
  );

  if (bismillahPattern.hasMatch(text)) {
    print("Matched Pattern 1!");
    print(text.replaceFirst(bismillahPattern, '').trim());
  } else {
    print("Pattern 1 Failed.");
    final basicText = text
        .replaceAll(RegExp(r'[^\u0621-\u064A\u0671\u06CC\u0649\u0629]'), '')
        .replaceAll('ٱ', 'ا')
        .replaceAll('أ', 'ا')
        .replaceAll('إ', 'ا')
        .replaceAll('آ', 'ا')
        .replaceAll('ی', 'ي')
        .replaceAll('ى', 'ي');
    print("BASIC TEXT:");
    print(basicText);
    if (basicText.startsWith('بسماللهالرحمنالرحيم')) {
      print("Matched Basic Text!");
      final words = text.trim().split(RegExp(r'\s+'));
      if (words.length >= 4) {
        print(words.sublist(4).join(' ').trim());
      } else {
        print("Less than 4 words after split");
      }
    } else {
      print("All patterns failed.");
    }
  }
}
