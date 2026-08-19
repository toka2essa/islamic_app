void main() {
  var text = "بِسۡمِ ٱللَّهِ ٱلرَّحۡمَـٰنِ ٱلرَّحِیمِ الۤمۤ";
  final basicText = text
      .replaceAll(RegExp(r'[^\u0621-\u063A\u0641-\u064A\u0671\u06CC\u0649\u0629]'), '')
      .replaceAll('ٱ', 'ا')
      .replaceAll('أ', 'ا')
      .replaceAll('إ', 'ا')
      .replaceAll('آ', 'ا')
      .replaceAll('ی', 'ي')
      .replaceAll('ى', 'ي');
  print(basicText);
}
