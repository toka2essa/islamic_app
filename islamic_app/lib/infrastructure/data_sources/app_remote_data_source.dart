import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;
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
  final FirebaseFirestore firestore;

  AppRemoteDataSourceImpl({required this.firestore});

  @override
  Future<List<AllahNameModel>> getAllahNames() async {
    try {
      final snapshot = await firestore
          .collection('allah_names')
          .orderBy('number')
          .get();
      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs
            .map((doc) => AllahNameModel.fromFirestore(doc))
            .toList();
      }
    } catch (_) {}
    return AppLocalDataFallback.allahNames;
  }

  @override
  Future<List<SurahModel>> getSurahs() async {
    try {
      final snapshot = await firestore
          .collection('surahs')
          .orderBy('number')
          .get();
      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs
            .map((doc) => SurahModel.fromFirestore(doc))
            .toList();
      }
    } catch (_) {}
    return AppLocalDataFallback.surahs;
  }

  @override
  Future<List<HadithModel>> getHadiths() async {
    try {
      final snapshot = await firestore
          .collection('hadiths')
          .orderBy('id')
          .get();
      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs
            .map((doc) => HadithModel.fromFirestore(doc))
            .toList();
      }
    } catch (_) {}
    return AppLocalDataFallback.hadiths;
  }

  @override
  Future<List<DuaModel>> getDuas() async {
    try {
      final snapshot = await firestore.collection('duas').orderBy('id').get();
      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs.map((doc) => DuaModel.fromFirestore(doc)).toList();
      }
    } catch (_) {}
    return await AppLocalDataFallback.getFullDuas();
  }

  @override
  Future<List<IslamicEventModel>> getIslamicEvents() async {
    try {
      final snapshot = await firestore
          .collection('islamic_events')
          .orderBy('month')
          .get();
      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs
            .map((doc) => IslamicEventModel.fromFirestore(doc))
            .toList();
      }
    } catch (_) {}
    return AppLocalDataFallback.islamicEvents;
  }

  @override
  Future<List<IslamicMonthModel>> getIslamicMonths() async {
    try {
      final snapshot = await firestore
          .collection('islamic_months')
          .orderBy('id')
          .get();
      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs
            .map((doc) => IslamicMonthModel.fromFirestore(doc))
            .toList();
      }
    } catch (_) {}
    return AppLocalDataFallback.islamicMonths;
  }

  @override
  Future<List<IslamicNameModel>> getIslamicNames() async {
    try {
      final snapshot = await firestore
          .collection('islamic_names')
          .orderBy('id')
          .get();
      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs
            .map((doc) => IslamicNameModel.fromFirestore(doc))
            .toList();
      }
    } catch (_) {}
    return AppLocalDataFallback.islamicNames;
  }

  @override
  Future<List<ZakatGuideModel>> getZakatGuides() async {
    try {
      final snapshot = await firestore.collection('zakat_guide').get();
      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs
            .map((doc) => ZakatGuideModel.fromFirestore(doc))
            .toList();
      }
    } catch (_) {}
    return AppLocalDataFallback.zakatGuides;
  }

  @override
  Future<List<ReciterModel>> getReciters() async {
    try {
      final snapshot = await firestore
          .collection('reciters')
          .orderBy('id')
          .get();
      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs
            .map((doc) => ReciterModel.fromFirestore(doc))
            .toList();
      }
    } catch (_) {}
    return AppLocalDataFallback.reciters;
  }

  @override
  Future<List<TafsirModel>> getTafasir() async {
    try {
      final snapshot = await firestore
          .collection('tafasir')
          .orderBy('id')
          .get();
      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs
            .map((doc) => TafsirModel.fromFirestore(doc))
            .toList();
      }
    } catch (_) {}
    return AppLocalDataFallback.tafasir;
  }

  @override
  Future<List<AyahModel>> getAyahs(int surahId) async {
    try {
      final snapshot = await firestore
          .collection('quran')
          .doc(surahId.toString())
          .collection('verses')
          .get();
      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs
            .map((doc) => AyahModel.fromFirestore(doc))
            .toList();
      }
    } catch (_) {}

    // Dynamic API fetch from Al-Quran API for all 114 Surahs if Firestore verses not present yet
    try {
      final response = await http
          .get(
            Uri.parse(
              'https://api.alquran.cloud/v1/surah//quran-uthmani$surahId',
            ),
          )
          .timeout(const Duration(seconds: 8));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final ayahsJson = data['data']['ayahs'] as List;
        return ayahsJson
            .map(
              (a) => AyahModel(
                number: a['number'] as int,
                text: a['text'] as String,
                surahId: surahId,
                numberInSurah: a['numberInSurah'] as int,
                juz: a['juz'] as int,
                page: a['page'] as int,
              ),
            )
            .toList();
      }
    } catch (_) {}

    return AppLocalDataFallback.ayahs;
  }
}
