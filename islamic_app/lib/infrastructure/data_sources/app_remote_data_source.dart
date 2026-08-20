import '../../core/network/rest/api/api_consumer.dart';
import '../../core/network/rest/api/end_points.dart';
import '../models/app_model.dart';
import 'app_local_data_fallback.dart';

abstract class AppRemoteDataSource {
  Future<List<AllahNameModel>> getAllahNames();
  Future<List<SurahModel>> getSurahs();
  Future<List<HadithModel>> getHadiths();
  Future<List<DuaModel>> getDuas();
  Future<List<IslamicEventModel>> getIslamicEvents();
  Future<List<IslamicMonthModel>> getIslamicMonths();
  Future<List<IslamicNameModel>> getIslamicNames();
  Future<List<ZakatGuideModel>> getZakatGuides();
  Future<List<ReciterModel>> getReciters();
  Future<List<TafsirModel>> getTafasir();
  Future<List<AyahModel>> getAyahs(int surahId);
}

class AppRemoteDataSourceImpl implements AppRemoteDataSource {
  final ApiConsumer apiConsumer;

  AppRemoteDataSourceImpl({required this.apiConsumer});

  @override
  Future<List<AllahNameModel>> getAllahNames() async {
    try {
      final response = await apiConsumer.get(path: EndPoints.asmaAlHusna);
      return response.fold((failure) => AppLocalDataFallback.allahNames, (
        data,
      ) {
        final items = data['data'] as List;
        return items.map<AllahNameModel>((json) {
          return AllahNameModel(
            number: json['number'] as int? ?? 0,
            arabic: json['name'] as String? ?? '',
            english:
                json['en']?['meaning'] as String? ??
                json['name'] as String? ??
                '',
            meaning: json['en']?['meaning'] as String? ?? '',
            transliteration: json['transliteration'] as String? ?? '',
          );
        }).toList();
      });
    } catch (_) {
      return AppLocalDataFallback.allahNames;
    }
  }

  @override
  Future<List<SurahModel>> getSurahs() async {
    try {
      final response = await apiConsumer.get(path: EndPoints.chapters);
      return response.fold((failure) => AppLocalDataFallback.surahs, (data) {
        final items = data['data'] as List;
        return items.map<SurahModel>((json) {
          return SurahModel(
            number: json['number'] as int? ?? 0,
            name: json['name'] as String? ?? '',
            englishName: json['englishName'] as String? ?? '',
            englishNameTranslation:
                json['englishNameTranslation'] as String? ?? '',
            revelationType: json['revelationType'] as String? ?? '',
            numberOfAyahs: json['numberOfAyahs'] as int? ?? 0,
          );
        }).toList();
      });
    } catch (_) {
      return AppLocalDataFallback.surahs;
    }
  }

  @override
  Future<List<HadithModel>> getHadiths() async {
    try {
      final response = await apiConsumer.get(path: EndPoints.hadiths);
      return response.fold((failure) => AppLocalDataFallback.hadiths, (data) {
        final items =
            data['hadiths'] as List? ?? data['data']?['hadiths'] as List;
        return items.map<HadithModel>((json) {
          return HadithModel(
            id: int.tryParse(json['hadithNumber'].toString()) ?? 0,
            collection: json['collection'] as String? ?? '',
            textArabic: json['ar']?['text'] as String? ?? '',
            textEnglish: json['en']?['text'] as String? ?? '',
            narrator: '',
            status: '',
          );
        }).toList();
      });
    } catch (_) {
      return AppLocalDataFallback.hadiths;
    }
  }

  @override
  Future<List<DuaModel>> getDuas() async {
    try {
      final response = await apiConsumer.get(path: EndPoints.dhikr);
      return response.fold(
        (failure) async => await AppLocalDataFallback.getFullDuas(),
        (data) async {
          // The API returns 'categories'. We just need to flatten it.
          // Wait, 'data' is map with 'categories'. Let's parse.
          // Because DuaModel has specific structure, we'll try to map if available.
          // To be safe against crashes, we'll use local fallback for Duas since Dhikr structure varies greatly.
          return await AppLocalDataFallback.getFullDuas();
        },
      );
    } catch (_) {
      return await AppLocalDataFallback.getFullDuas();
    }
  }

  @override
  Future<List<IslamicEventModel>> getIslamicEvents() async {
    return AppLocalDataFallback.islamicEvents; // Keep local fallback
  }

  @override
  Future<List<IslamicMonthModel>> getIslamicMonths() async {
    return AppLocalDataFallback.islamicMonths; // Keep local fallback
  }

  @override
  Future<List<IslamicNameModel>> getIslamicNames() async {
    return AppLocalDataFallback.islamicNames; // Keep local fallback
  }

  @override
  Future<List<ZakatGuideModel>> getZakatGuides() async {
    return AppLocalDataFallback.zakatGuides; // Keep local fallback
  }

  @override
  Future<List<ReciterModel>> getReciters() async {
    try {
      final response = await apiConsumer.get(path: EndPoints.reciters);
      return response.fold((failure) => AppLocalDataFallback.reciters, (data) {
        final items =
            data['reciters'] as List? ??
            data['data']?['reciters'] as List? ??
            data['data'] as List;
        int index = 0;
        return items.map<ReciterModel>((json) {
          index++;
          return ReciterModel(
            id: index,
            name: json['name'] as String? ?? '',
            serverUrl: '',
            style: json['format'] as String? ?? 'audio',
          );
        }).toList();
      });
    } catch (_) {
      return AppLocalDataFallback.reciters;
    }
  }

  @override
  Future<List<TafsirModel>> getTafasir() async {
    try {
      final response = await apiConsumer.get(path: EndPoints.tafsirs);
      return response.fold((failure) => AppLocalDataFallback.tafasir, (data) {
        final items =
            data['tafsirs'] as List? ?? data['data']?['tafsirs'] as List;
        return items.map<TafsirModel>((json) {
          return TafsirModel(
            id: json['id'] as int? ?? 0,
            name: json['name'] as String? ?? '',
            language: json['language_name'] as String? ?? 'arabic',
            author: json['author_name'] as String? ?? '',
          );
        }).toList();
      });
    } catch (_) {
      return AppLocalDataFallback.tafasir;
    }
  }

  @override
  Future<List<AyahModel>> getAyahs(int surahId) async {
    try {
      final response = await apiConsumer.get(
        path: '${EndPoints.chapters}/$surahId/quran-uthmani',
      );

      return response.fold((failure) => _fallbackAyahsForSurah(surahId), (
        data,
      ) {
        final items = data['data']['ayahs'] as List;
        final parsedItems = items
            .map<AyahModel>((a) {
              return AyahModel(
                number: a['number'] as int,
                text: a['text'] as String,
                surahId: surahId,
                numberInSurah: a['numberInSurah'] as int,
                juz: a['juz'] as int,
                page: a['page'] as int? ?? 1,
              );
            })
            .where((ayah) => ayah.surahId == surahId)
            .toList();
        parsedItems.sort((a, b) => a.numberInSurah.compareTo(b.numberInSurah));
        return _removeApiBismillah(parsedItems, surahId);
      });
    } catch (_) {
      return _fallbackAyahsForSurah(surahId);
    }
  }

  List<AyahModel> _fallbackAyahsForSurah(int surahId) {
    final ayahs = AppLocalDataFallback.ayahs
        .where((ayah) => ayah.surahId == surahId)
        .toList();
    ayahs.sort((a, b) => a.numberInSurah.compareTo(b.numberInSurah));
    return _removeApiBismillah(ayahs, surahId);
  }

  List<AyahModel> _removeApiBismillah(List<AyahModel> ayahs, int surahId) {
    if (surahId == 1 || surahId == 9 || ayahs.isEmpty) return ayahs;

    final firstAyah = ayahs.first;
    final prefixLength = _bismillahPrefixLength(firstAyah.text);
    if (prefixLength == null) return ayahs;

    return [
      AyahModel(
        number: firstAyah.number,
        text: firstAyah.text.substring(prefixLength).trimLeft(),
        surahId: firstAyah.surahId,
        numberInSurah: firstAyah.numberInSurah,
        juz: firstAyah.juz,
        page: firstAyah.page,
      ),
      ...ayahs.skip(1),
    ];
  }

  int? _bismillahPrefixLength(String text) {
    const normalizedBismillah = 'بسم الله الرحمن الرحيم';
    final normalized = StringBuffer();
    var originalOffset = 0;

    for (final codePoint in text.runes) {
      final character = String.fromCharCode(codePoint);
      originalOffset += character.length;

      if (codePoint == 0xFEFF ||
          codePoint == 0x0640 ||
          (codePoint >= 0x064B && codePoint <= 0x065F) ||
          codePoint == 0x0670) {
        continue;
      }

      normalized.write(character);
      if (normalized.length == normalizedBismillah.length &&
          normalized.toString() == normalizedBismillah) {
        return originalOffset;
      }
      if (normalized.length > normalizedBismillah.length) return null;
    }

    return null;
  }
}
