import 'package:alera_ua/common/constants/api_constants.dart';
import 'package:alera_ua/features/alerts/data/repository/alerts_repository_impl.dart';
import 'package:alera_ua/features/alerts/data/services/alert_remote_data_source.dart';
import 'package:alera_ua/features/alerts/domain/repository/alerts_repository.dart';
import 'package:alera_ua/features/alerts/presentation/map/bloc/alerts_map_cubit.dart';
import 'package:alera_ua/features/alerts/presentation/region/bloc/region_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.I;

Future<void> setupDependencies() async {
  sl
    ..registerLazySingleton<Dio>(
      () => Dio(
        BaseOptions(
          baseUrl: ApiConstants.baseUrl,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      ),
    )
    ..registerLazySingleton<AlertRemoteDataSource>(
      () => AlertRemoteDataSource(dio: sl<Dio>()),
    )
    ..registerLazySingleton<AlertsRepository>(
      () => AlertsRepositoryImpl(
        alertRemoteDataSource: sl<AlertRemoteDataSource>(),
      ),
    )
    ..registerFactory<AlertsMapCubit>(
      () => AlertsMapCubit(sl<AlertsRepository>()),
    )
    ..registerFactory<RegionCubit>(() => RegionCubit(sl<AlertsRepository>()));
}
