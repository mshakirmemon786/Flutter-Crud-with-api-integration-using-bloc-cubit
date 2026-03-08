import 'package:get_it/get_it.dart';
import '../../modules/start/get_started_cubit.dart';
import 'local_storage_service.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Local storage service
  sl.registerLazySingleton(() => LocalStorageService());

  // Cubits
  sl.registerFactory(() => GetStartedCubit());
}