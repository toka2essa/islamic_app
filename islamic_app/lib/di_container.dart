import 'package:get_it/get_it.dart';

import 'core/network/rest/api/api_consumer.dart';
import 'core/network/rest/api/api_consumer_impl.dart';
import 'domain/repositories/app_repository.dart';
import 'infrastructure/data_sources/app_remote_data_source.dart';
import 'infrastructure/repositories/app_repository_impl.dart';
import 'presentation/cubit/app_cubit.dart';

final sl = GetIt.instance; // sl: service locator

Future<void> init() async {
  // App Cubit
  sl.registerFactory(() => AppCubit(appRepository: sl()));

  // Repository
  sl.registerLazySingleton<AppRepository>(
    () => AppRepositoryImpl(remoteDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<AppRemoteDataSource>(
    () => AppRemoteDataSourceImpl(apiConsumer: sl()),
  );

  // External
  sl.registerLazySingleton<ApiConsumer>(() => ApiConsumerImpl());
}
