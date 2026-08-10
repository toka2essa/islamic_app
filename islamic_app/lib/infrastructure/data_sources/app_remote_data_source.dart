import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/app_model.dart';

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
      final snapshot = await firestore.collection('allah_names').orderBy('number').get();
      return snapshot.docs.map((doc) => AllahNameModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to fetch allah names: $e');
    }
  }

  @override
  Future<List<SurahModel>> getSurahs() async {
    try {
      final snapshot = await firestore.collection('surahs').orderBy('number').get();
      return snapshot.docs.map((doc) => SurahModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to fetch surahs: $e');
    }
  }

  @override
  Future<List<HadithModel>> getHadiths() async {
    try {
      final snapshot = await firestore.collection('hadiths').orderBy('id').get();
      return snapshot.docs.map((doc) => HadithModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to fetch hadiths: $e');
    }
  }

  @override
  Future<List<DuaModel>> getDuas() async {
    try {
      final snapshot = await firestore.collection('duas').orderBy('id').get();
      return snapshot.docs.map((doc) => DuaModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to fetch duas: $e');
    }
  }

  @override
  Future<List<IslamicEventModel>> getIslamicEvents() async {
    try {
      final snapshot = await firestore.collection('islamic_events').orderBy('month').get();
      return snapshot.docs.map((doc) => IslamicEventModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to fetch islamic events: $e');
    }
  }

  @override
  Future<List<IslamicMonthModel>> getIslamicMonths() async {
    try {
      final snapshot = await firestore.collection('islamic_months').orderBy('id').get();
      return snapshot.docs.map((doc) => IslamicMonthModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to fetch islamic months: $e');
    }
  }

  @override
  Future<List<IslamicNameModel>> getIslamicNames() async {
    try {
      final snapshot = await firestore.collection('islamic_names').orderBy('id').get();
      return snapshot.docs.map((doc) => IslamicNameModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to fetch islamic names: $e');
    }
  }

  @override
  Future<List<ZakatGuideModel>> getZakatGuides() async {
    try {
      final snapshot = await firestore.collection('zakat_guide').get();
      return snapshot.docs.map((doc) => ZakatGuideModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to fetch zakat guides: $e');
    }
  }

  @override
  Future<List<ReciterModel>> getReciters() async {
    try {
      final snapshot = await firestore.collection('reciters').orderBy('id').get();
      return snapshot.docs.map((doc) => ReciterModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to fetch reciters: $e');
    }
  }

  @override
  Future<List<TafsirModel>> getTafasir() async {
    try {
      final snapshot = await firestore.collection('tafasir').orderBy('id').get();
      return snapshot.docs.map((doc) => TafsirModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to fetch tafasir: $e');
    }
  }

  @override
  Future<List<AyahModel>> getAyahs(int surahId) async {
    try {
      final snapshot = await firestore
          .collection('quran')
          .where('surahId', isEqualTo: surahId)
          .orderBy('numberInSurah')
          .get();
      return snapshot.docs.map((doc) => AyahModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to fetch ayahs: $e');
    }
  }
}
