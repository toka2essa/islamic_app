import 'package:equatable/equatable.dart';

// --- Allah Name Entity ---
class AllahName extends Equatable {
  final int number;
  final String arabic;
  final String english;
  final String meaning;
  final String transliteration;

  const AllahName({
    required this.number,
    required this.arabic,
    required this.english,
    required this.meaning,
    required this.transliteration,
  });

  @override
  List<Object?> get props => [
        number,
        arabic,
        english,
        meaning,
        transliteration,
      ];
}

// --- Surah Entity ---
class Surah extends Equatable {
  final int number;
  final String name;
  final String englishName;
  final String englishNameTranslation;
  final int numberOfAyahs;
  final String revelationType;

  const Surah({
    required this.number,
    required this.name,
    required this.englishName,
    required this.englishNameTranslation,
    required this.numberOfAyahs,
    required this.revelationType,
  });

  @override
  List<Object?> get props => [
        number,
        name,
        englishName,
        englishNameTranslation,
        numberOfAyahs,
        revelationType,
      ];
}

// --- Hadith Entity ---
class Hadith extends Equatable {
  final int id;
  final String collection;
  final String textArabic;
  final String textEnglish;
  final String narrator;
  final String status;

  const Hadith({
    required this.id,
    required this.collection,
    required this.textArabic,
    required this.textEnglish,
    required this.narrator,
    required this.status,
  });

  @override
  List<Object?> get props => [
        id,
        collection,
        textArabic,
        textEnglish,
        narrator,
        status,
      ];
}

// --- Dua Entity ---
class Dua extends Equatable {
  final int id;
  final String category;
  final String arabic;
  final String english;
  final String reference;

  const Dua({
    required this.id,
    required this.category,
    required this.arabic,
    required this.english,
    required this.reference,
  });

  @override
  List<Object?> get props => [
        id,
        category,
        arabic,
        english,
        reference,
      ];
}

// --- Islamic Event Entity ---
class IslamicEvent extends Equatable {
  final int day;
  final int month;
  final String name;
  final String description;

  const IslamicEvent({
    required this.day,
    required this.month,
    required this.name,
    required this.description,
  });

  @override
  List<Object?> get props => [day, month, name, description];
}

// --- Islamic Month Entity ---
class IslamicMonth extends Equatable {
  final int id;
  final String nameArabic;
  final String nameEnglish;
  final String description;

  const IslamicMonth({
    required this.id,
    required this.nameArabic,
    required this.nameEnglish,
    required this.description,
  });

  @override
  List<Object?> get props => [id, nameArabic, nameEnglish, description];
}

// --- Islamic Name Entity ---
class IslamicName extends Equatable {
  final int id;
  final String name;
  final String meaning;
  final String gender;

  const IslamicName({
    required this.id,
    required this.name,
    required this.meaning,
    required this.gender,
  });

  @override
  List<Object?> get props => [id, name, meaning, gender];
}

// --- Zakat Guide Entity ---
class ZakatGuide extends Equatable {
  final int id;
  final String category;
  final String description;
  final double rate;

  const ZakatGuide({
    required this.id,
    required this.category,
    required this.description,
    required this.rate,
  });

  @override
  List<Object?> get props => [id, category, description, rate];
}

// --- Ayah Entity ---
class Ayah extends Equatable {
  final int number;
  final String text;
  final int surahId;
  final int numberInSurah;
  final int juz;
  final int page;

  const Ayah({
    required this.number,
    required this.text,
    required this.surahId,
    required this.numberInSurah,
    required this.juz,
    required this.page,
  });

  @override
  List<Object?> get props => [number, text, surahId, numberInSurah, juz];
}

// --- Reciter Entity ---
class Reciter extends Equatable {
  final int id;
  final String name;
  final String serverUrl;
  final String style;

  const Reciter({
    required this.id,
    required this.name,
    required this.serverUrl,
    required this.style,
  });

  @override
  List<Object?> get props => [id, name, serverUrl, style];
}

// --- Tafsir Entity ---
class Tafsir extends Equatable {
  final int id;
  final String name;
  final String author;
  final String language;

  const Tafsir({
    required this.id,
    required this.name,
    required this.author,
    required this.language,
  });

  @override
  List<Object?> get props => [id, name, author, language];
}
