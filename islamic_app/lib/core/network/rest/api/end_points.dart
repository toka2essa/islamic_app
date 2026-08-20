class EndPoints {
  static const String baseUrl = 'https://api.islamic.app/v1';
  static const String quranBaseUrl = 'https://api.alquran.cloud/v1';

  static const String chapters = '$quranBaseUrl/surah';
  
  static const String timings = '$baseUrl/timings/today';
  static const String asmaAlHusna = '$baseUrl/asma-al-husna';
  static const String tafsirs = '$baseUrl/resources/tafsirs';
  static const String reciters = '$baseUrl/audio/reciters';
  static const String dhikr = '$baseUrl/dhikr';

  // Example for Nawawi hadiths. Will map to nawawi book 1 for simplicity if not paginating
  static const String hadiths = '$baseUrl/hadith/collections/bukhari/books/1/hadiths';
}
