import 'package:fpdart/fpdart.dart';
import '../../core/error/failures.dart';
import '../entities/app_entities.dart';

abstract class AppRepository {
  Future<Either<Failure, List<AllahName>>> getAllahNames();
  Future<Either<Failure, List<Surah>>> getSurahs();
  Future<Either<Failure, List<Hadith>>> getHadiths();
  Future<Either<Failure, List<Dua>>> getDuas();
  Future<Either<Failure, List<IslamicEvent>>> getIslamicEvents();
  Future<Either<Failure, List<IslamicMonth>>> getIslamicMonths();
  Future<Either<Failure, List<IslamicName>>> getIslamicNames();
  Future<Either<Failure, List<ZakatGuide>>> getZakatGuides();
  Future<Either<Failure, List<Reciter>>> getReciters();
  Future<Either<Failure, List<Tafsir>>> getTafasir();
  Future<Either<Failure, List<Ayah>>> getAyahs(int surahId);
}
