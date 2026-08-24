import 'package:get_it/get_it.dart';
import '../../data/datasources/profile_remote_data_source.dart';
import '../../data/repositories/profile_repository_impl.dart';
import '../../domain/repositories/profile_repository.dart';
import '../../domain/usecases/get_home_profiles.dart';
import '../../presentation/home/bloc/home_bloc.dart';
import '../network/api_client.dart';

final GetIt sl = GetIt.instance;

void setupInjector() {
  sl.registerLazySingleton<ApiClient>(() => ApiClient());

  sl.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(sl()),
  );

  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(sl()),
  );

  sl.registerLazySingleton<GetHomeProfiles>(() => GetHomeProfiles(sl()));

  sl.registerFactory<HomeBloc>(() => HomeBloc(sl()));
}
