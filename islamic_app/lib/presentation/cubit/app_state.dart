import 'package:equatable/equatable.dart';
import '../../../domain/entities/app_entities.dart';

enum AppStatus { initial, loading, success, error }

class AppState extends Equatable {
  final AppStatus status;
  final String? errorMessage;
  
  // App Data
  final List<AllahName> allahNames;
  final List<Surah> surahs;
  final List<Hadith> hadiths;
  final List<Dua> duas;
  final List<IslamicEvent> islamicEvents;
  final List<IslamicMonth> islamicMonths;
  final List<IslamicName> islamicNames;
  final List<ZakatGuide> zakatGuides;
  
  // New features
  final List<Reciter> reciters;
  final List<Tafsir> tafasir;
  final List<Ayah> currentAyahs; // Ayahs of the currently opened Surah

  const AppState({
    this.status = AppStatus.initial,
    this.errorMessage,
    this.surahs = const [],
    this.allahNames = const [],
    this.hadiths = const [],
    this.duas = const [],
    this.islamicEvents = const [],
    this.islamicMonths = const [],
    this.islamicNames = const [],
    this.zakatGuides = const [],
    this.reciters = const [],
    this.tafasir = const [],
    this.currentAyahs = const [],
  });

  AppState copyWith({
    AppStatus? status,
    String? errorMessage,
    List<Surah>? surahs,
    List<AllahName>? allahNames,
    List<Hadith>? hadiths,
    List<Dua>? duas,
    List<IslamicEvent>? islamicEvents,
    List<IslamicMonth>? islamicMonths,
    List<IslamicName>? islamicNames,
    List<ZakatGuide>? zakatGuides,
    List<Reciter>? reciters,
    List<Tafsir>? tafasir,
    List<Ayah>? currentAyahs,
  }) {
    return AppState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      surahs: surahs ?? this.surahs,
      allahNames: allahNames ?? this.allahNames,
      hadiths: hadiths ?? this.hadiths,
      duas: duas ?? this.duas,
      islamicEvents: islamicEvents ?? this.islamicEvents,
      islamicMonths: islamicMonths ?? this.islamicMonths,
      islamicNames: islamicNames ?? this.islamicNames,
      zakatGuides: zakatGuides ?? this.zakatGuides,
      reciters: reciters ?? this.reciters,
      tafasir: tafasir ?? this.tafasir,
      currentAyahs: currentAyahs ?? this.currentAyahs,
    );
  }

  @override
  List<Object?> get props => [
        status,
        errorMessage,
        surahs,
        allahNames,
        hadiths,
        duas,
        islamicEvents,
        islamicMonths,
        islamicNames,
        zakatGuides,
        reciters,
        tafasir,
        currentAyahs,
      ];
}
