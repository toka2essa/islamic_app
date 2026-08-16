import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/app_repository.dart';
import 'app_state.dart';

class AppCubit extends Cubit<AppState> {
  final AppRepository appRepository;

  AppCubit({required this.appRepository}) : super(const AppState());

  Future<void> fetchAllahNames() async {
    // If we already have the data, don't fetch again
    if (state.allahNames.isNotEmpty) return;

    emit(state.copyWith(status: AppStatus.loading));

    final result = await appRepository.getAllahNames();

    result.fold(
      (failure) => emit(
        state.copyWith(status: AppStatus.error, errorMessage: failure.message),
      ),
      (names) =>
          emit(state.copyWith(status: AppStatus.success, allahNames: names)),
    );
  }

  Future<void> fetchHadiths() async {
    if (state.hadiths.isNotEmpty) return;

    emit(state.copyWith(status: AppStatus.loading));

    final result = await appRepository.getHadiths();

    result.fold(
      (failure) => emit(
        state.copyWith(status: AppStatus.error, errorMessage: failure.message),
      ),
      (hadiths) =>
          emit(state.copyWith(status: AppStatus.success, hadiths: hadiths)),
    );
  }

  Future<void> fetchIslamicEvents() async {
    if (state.islamicEvents.isNotEmpty) return;

    emit(state.copyWith(status: AppStatus.loading));

    final result = await appRepository.getIslamicEvents();

    result.fold(
      (failure) => emit(
        state.copyWith(status: AppStatus.error, errorMessage: failure.message),
      ),
      (events) => emit(
        state.copyWith(status: AppStatus.success, islamicEvents: events),
      ),
    );
  }

  Future<void> fetchDuas() async {
    if (state.duas.isNotEmpty) return;

    emit(state.copyWith(status: AppStatus.loading));

    final result = await appRepository.getDuas();

    result.fold(
      (failure) => emit(
        state.copyWith(status: AppStatus.error, errorMessage: failure.message),
      ),
      (duas) => emit(state.copyWith(status: AppStatus.success, duas: duas)),
    );
  }

  Future<void> fetchIslamicMonths() async {
    if (state.islamicMonths.isNotEmpty) return;

    emit(state.copyWith(status: AppStatus.loading));

    final result = await appRepository.getIslamicMonths();

    result.fold(
      (failure) => emit(
        state.copyWith(status: AppStatus.error, errorMessage: failure.message),
      ),
      (months) => emit(
        state.copyWith(status: AppStatus.success, islamicMonths: months),
      ),
    );
  }

  Future<void> fetchIslamicNames() async {
    if (state.islamicNames.isNotEmpty) return;

    emit(state.copyWith(status: AppStatus.loading));

    final result = await appRepository.getIslamicNames();

    result.fold(
      (failure) => emit(
        state.copyWith(status: AppStatus.error, errorMessage: failure.message),
      ),
      (names) =>
          emit(state.copyWith(status: AppStatus.success, islamicNames: names)),
    );
  }

  Future<void> fetchSurahs() async {
    if (state.surahs.isNotEmpty) return;

    emit(state.copyWith(status: AppStatus.loading));

    final result = await appRepository.getSurahs();

    result.fold(
      (failure) => emit(
        state.copyWith(status: AppStatus.error, errorMessage: failure.message),
      ),
      (surahs) =>
          emit(state.copyWith(status: AppStatus.success, surahs: surahs)),
    );
  }

  Future<void> fetchZakatGuides() async {
    if (state.zakatGuides.isNotEmpty) return;

    emit(state.copyWith(status: AppStatus.loading));

    final result = await appRepository.getZakatGuides();

    result.fold(
      (failure) => emit(
        state.copyWith(status: AppStatus.error, errorMessage: failure.message),
      ),
      (guides) =>
          emit(state.copyWith(status: AppStatus.success, zakatGuides: guides)),
    );
  }

  Future<void> fetchAyahs(int surahId) async {
    emit(state.copyWith(status: AppStatus.loading, currentAyahs: []));

    final result = await appRepository.getAyahs(surahId);

    result.fold(
      (failure) => emit(
        state.copyWith(status: AppStatus.error, errorMessage: failure.message),
      ),
      (ayahs) => emit(
        state.copyWith(status: AppStatus.success, currentAyahs: ayahs),
      ),
    );
  }
}

