extension ArabicNumbers on int {
  String toArabicDigits() {
    const westernDigits = '0123456789';
    const arabicDigits = '٠١٢٣٤٥٦٧٨٩';

    return toString().split('').map((digit) {
      final index = westernDigits.indexOf(digit);
      return index == -1 ? digit : arabicDigits[index];
    }).join();
  }
}
