import 'package:fpdart/fpdart.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/app_entities.dart';
import '../../domain/repositories/app_repository.dart';
import '../data_sources/app_remote_data_source.dart';

class AppRepositoryImpl implements AppRepository {
  final AppRemoteDataSource remoteDataSource;

  AppRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<AllahName>>> getAllahNames() async {
    try {
      final names = await remoteDataSource.getAllahNames();
      return Right(names);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch allah names: $e'));
    }
  }

  @override
  Future<Either<Failure, List<Surah>>> getSurahs() async {
    try {
      final surahs = await remoteDataSource.getSurahs();
      return Right(surahs);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch surahs: $e'));
    }
  }

  @override
  Future<Either<Failure, List<Hadith>>> getHadiths() async {
    try {
      final hadiths = await remoteDataSource.getHadiths();
      return Right(hadiths);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch hadiths: $e'));
    }
  }

  @override
  Future<Either<Failure, List<Dua>>> getDuas() async {
    try {
      final duas = await remoteDataSource.getDuas();
      return Right(duas);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch duas: $e'));
    }
  }

  @override
  Future<Either<Failure, List<IslamicEvent>>> getIslamicEvents() async {
    try {
      final events = await remoteDataSource.getIslamicEvents();
      return Right(events);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch islamic events: $e'));
    }
  }

  @override
  Future<Either<Failure, List<IslamicMonth>>> getIslamicMonths() async {
    try {
      final months = await remoteDataSource.getIslamicMonths();
      return Right(months);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch islamic months: $e'));
    }
  }

  @override
  Future<Either<Failure, List<IslamicName>>> getIslamicNames() async {
    try {
      final names = await remoteDataSource.getIslamicNames();
      return Right(names);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch islamic names: $e'));
    }
  }

  @override
  Future<Either<Failure, List<ZakatGuide>>> getZakatGuides() async {
    try {
      final zakatGuides = await remoteDataSource.getZakatGuides();
      return Right(zakatGuides);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Reciter>>> getReciters() async {
    try {
      final reciters = await remoteDataSource.getReciters();
      return Right(reciters);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Tafsir>>> getTafasir() async {
    try {
      final tafasir = await remoteDataSource.getTafasir();
      return Right(tafasir);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Ayah>>> getAyahs(int surahId) async {
    try {
      final ayahs = await remoteDataSource.getAyahs(surahId);
      return Right(ayahs);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
