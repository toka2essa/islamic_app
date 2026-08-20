/// Extension to convert numbers to Arabic digits
extension ArabicNumbersExtension on int {
  /// Converts a number to Arabic digits (٠١٢٣٤٥٦٧٨٩)
  String toArabicDigits() {
    const arabicDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    final digits = toString().split('').map((digit) {
      final index = int.tryParse(digit);
      return index != null ? arabicDigits[index] : digit;
    }).join();
    return '\u202A$digits\u202C';
  }
}

extension ArabicNumbersExtensionDouble on double {
  /// Converts a double number to Arabic digits (٠١٢٣٤٥٦٧٨٩)
  String toArabicDigits() {
    const arabicDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    final digits = toStringAsFixed(0).split('').map((digit) {
      final index = int.tryParse(digit);
      return index != null ? arabicDigits[index] : digit;
    }).join();
    return '\u202A$digits\u202C';
  }
}
