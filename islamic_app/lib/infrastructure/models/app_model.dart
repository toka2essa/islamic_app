import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/app_entities.dart';

// --- Allah Name Model ---
class AllahNameModel extends AllahName {
  const AllahNameModel({
    required super.number,
    required super.arabic,
    required super.english,
    required super.meaning,
    required super.transliteration,
  });

  factory AllahNameModel.fromJson(Map<String, dynamic> json) {
    return AllahNameModel(
      number: json['number'] as int? ?? 0,
      arabic: json['arabic'] as String? ?? '',
      english: json['english'] as String? ?? '',
      meaning: json['meaning'] as String? ?? '',
      transliteration: json['transliteration'] as String? ?? '',
    );
  }

  factory AllahNameModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return AllahNameModel.fromJson(data);
  }

  Map<String, dynamic> toJson() {
    return {
      'number': number,
      'arabic': arabic,
      'english': english,
      'meaning': meaning,
      'transliteration': transliteration,
    };
  }
}

// --- Surah Model ---
class SurahModel extends Surah {
  const SurahModel({
    required super.number,
    required super.name,
    required super.englishName,
    required super.englishNameTranslation,
    required super.numberOfAyahs,
    required super.revelationType,
  });

  factory SurahModel.fromJson(Map<String, dynamic> json) {
    return SurahModel(
      number: json['number'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      englishName: json['englishName'] as String? ?? '',
      englishNameTranslation: json['englishNameTranslation'] as String? ?? '',
      numberOfAyahs: json['numberOfAyahs'] as int? ?? 0,
      revelationType: json['revelationType'] as String? ?? '',
    );
  }

  factory SurahModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return SurahModel.fromJson(data);
  }

  Map<String, dynamic> toJson() {
    return {
      'number': number,
      'name': name,
      'englishName': englishName,
      'englishNameTranslation': englishNameTranslation,
      'numberOfAyahs': numberOfAyahs,
      'revelationType': revelationType,
    };
  }
}

// --- Hadith Model ---
class HadithModel extends Hadith {
  const HadithModel({
    required super.id,
    required super.collection,
    required super.textArabic,
    required super.textEnglish,
    required super.narrator,
    required super.status,
  });

  factory HadithModel.fromJson(Map<String, dynamic> json) {
    return HadithModel(
      id: json['id'] as int? ?? 0,
      collection: json['collection'] as String? ?? '',
      textArabic: json['textArabic'] as String? ?? '',
      textEnglish: json['textEnglish'] as String? ?? '',
      narrator: json['narrator'] as String? ?? '',
      status: json['status'] as String? ?? '',
    );
  }

  factory HadithModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return HadithModel.fromJson(data);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'collection': collection,
      'textArabic': textArabic,
      'textEnglish': textEnglish,
      'narrator': narrator,
      'status': status,
    };
  }
}

// --- Dua Model ---
class DuaModel extends Dua {
  const DuaModel({
    required super.id,
    required super.category,
    required super.arabic,
    required super.english,
    required super.reference,
  });

  factory DuaModel.fromJson(Map<String, dynamic> json) {
    return DuaModel(
      id: json['id'] as int? ?? 0,
      category: json['category'] as String? ?? '',
      arabic: json['arabic'] as String? ?? '',
      english: json['english'] as String? ?? '',
      reference: json['reference'] as String? ?? '',
    );
  }

  factory DuaModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return DuaModel.fromJson(data);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category': category,
      'arabic': arabic,
      'english': english,
      'reference': reference,
    };
  }
}

// --- Islamic Event Model ---
class IslamicEventModel extends IslamicEvent {
  const IslamicEventModel({
    required super.day,
    required super.month,
    required super.name,
    required super.description,
  });

  factory IslamicEventModel.fromJson(Map<String, dynamic> json) {
    return IslamicEventModel(
      day: json['day'] as int? ?? 0,
      month: json['month'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      description: json['description'] as String? ?? '',
    );
  }

  factory IslamicEventModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return IslamicEventModel.fromJson(data);
  }

  Map<String, dynamic> toJson() {
    return {
      'day': day,
      'month': month,
      'name': name,
      'description': description,
    };
  }
}

// --- Islamic Month Model ---
class IslamicMonthModel extends IslamicMonth {
  const IslamicMonthModel({
    required super.id,
    required super.nameArabic,
    required super.nameEnglish,
    required super.description,
  });

  factory IslamicMonthModel.fromJson(Map<String, dynamic> json) {
    return IslamicMonthModel(
      id: json['id'] as int? ?? 0,
      nameArabic: json['nameArabic'] as String? ?? '',
      nameEnglish: json['nameEnglish'] as String? ?? '',
      description: json['description'] as String? ?? '',
    );
  }

  factory IslamicMonthModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return IslamicMonthModel.fromJson(data);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nameArabic': nameArabic,
      'nameEnglish': nameEnglish,
      'description': description,
    };
  }
}

// --- Islamic Name Model ---
class IslamicNameModel extends IslamicName {
  const IslamicNameModel({
    required super.id,
    required super.name,
    required super.meaning,
    required super.gender,
  });

  factory IslamicNameModel.fromJson(Map<String, dynamic> json) {
    return IslamicNameModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      meaning: json['meaning'] as String? ?? '',
      gender: json['gender'] as String? ?? '',
    );
  }

  factory IslamicNameModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return IslamicNameModel.fromJson(data);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'meaning': meaning,
      'gender': gender,
    };
  }
}

// --- Zakat Guide Model ---
class ZakatGuideModel extends ZakatGuide {
  const ZakatGuideModel({
    required super.id,
    required super.category,
    required super.description,
    required super.rate,
  });

  factory ZakatGuideModel.fromJson(Map<String, dynamic> json) {
    return ZakatGuideModel(
      id: json['id'] as int? ?? 0,
      category: json['category'] as String? ?? '',
      description: json['description'] as String? ?? '',
      rate: (json['rate'] as num?)?.toDouble() ?? 0.0,
    );
  }

  factory ZakatGuideModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ZakatGuideModel.fromJson(data);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category': category,
      'description': description,
      'rate': rate,
    };
  }
}

// --- Ayah Model ---
class AyahModel extends Ayah {
  const AyahModel({
    required super.number,
    required super.text,
    required super.surahId,
    required super.numberInSurah,
    required super.juz,
  });

  factory AyahModel.fromJson(Map<String, dynamic> json) {
    return AyahModel(
      number: json['number'] as int? ?? 0,
      text: json['text'] as String? ?? '',
      surahId: json['surahId'] as int? ?? 0,
      numberInSurah: json['numberInSurah'] as int? ?? 0,
      juz: json['juz'] as int? ?? 0,
    );
  }

  factory AyahModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return AyahModel.fromJson(data);
  }

  Map<String, dynamic> toJson() {
    return {
      'number': number,
      'text': text,
      'surahId': surahId,
      'numberInSurah': numberInSurah,
      'juz': juz,
    };
  }
}

// --- Reciter Model ---
class ReciterModel extends Reciter {
  const ReciterModel({
    required super.id,
    required super.name,
    required super.serverUrl,
    required super.style,
  });

  factory ReciterModel.fromJson(Map<String, dynamic> json) {
    return ReciterModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      serverUrl: json['serverUrl'] as String? ?? '',
      style: json['style'] as String? ?? '',
    );
  }

  factory ReciterModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ReciterModel.fromJson(data);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'serverUrl': serverUrl,
      'style': style,
    };
  }
}

// --- Tafsir Model ---
class TafsirModel extends Tafsir {
  const TafsirModel({
    required super.id,
    required super.name,
    required super.author,
    required super.language,
  });

  factory TafsirModel.fromJson(Map<String, dynamic> json) {
    return TafsirModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      author: json['author'] as String? ?? '',
      language: json['language'] as String? ?? '',
    );
  }

  factory TafsirModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return TafsirModel.fromJson(data);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'author': author,
      'language': language,
    };
  }
}
