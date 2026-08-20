class JuzHelper {
  static int getPrimaryJuzNumber(int surahNumber) {
    if (surahNumber < 1) return 1;
    if (surahNumber > 114) return 30;
    return (((surahNumber - 1) * 30) ~/ 114) + 1;
  }
}
