import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';

import 'blocs/analysis_bloc.dart';
import 'blocs/auth_bloc.dart';
import 'blocs/cdss_bloc.dart';
import 'core/api_client.dart';
import 'services/analysis_service.dart';
import 'services/auth_service.dart';
import 'services/cdss_service.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerLazySingleton(() => const FlutterSecureStorage());
  sl.registerLazySingleton(() => ApiClient(sl()));
  sl.registerLazySingleton(() => AuthService(sl(), sl()));
  sl.registerLazySingleton(() => CdssService(sl()));
  sl.registerLazySingleton(() => AnalysisService(sl()));
  sl.registerFactory(() => AuthBloc(sl()));
  sl.registerFactory(() => CdssBloc(sl()));
  sl.registerFactory(() => AnalysisBloc(sl()));
}
