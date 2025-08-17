import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:mante_equipos01/src/data/datasources/equipo_remote_datasource.dart';
import 'package:mante_equipos01/src/data/repositories/equipo_repository_impl.dart';
import 'package:mante_equipos01/src/domain/repositories/equipo_repository.dart';
import 'package:mante_equipos01/src/domain/usecases/get_all_equipos.dart';
import 'package:mante_equipos01/src/presentation/bloc/equipos_bloc/equipos_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //? Features - Equipos

  // Bloc
  // Se registra como factory porque queremos una nueva instancia cada vez que se necesite,
  // por ejemplo, si la pantalla se destruye y se vuelve a crear.
  sl.registerFactory(() => EquiposBloc(getAllEquipos: sl()));

  // Use cases
  // Se registra como lazy singleton porque no necesitamos más de una instancia en toda la app.
  sl.registerLazySingleton(() => GetAllEquipos(sl()));

  // Repository
  sl.registerLazySingleton<EquipoRepository>(
    () => EquipoRepositoryImpl(remoteDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<EquipoRemoteDataSource>(
    () => EquipoRemoteDataSourceImpl(client: sl()),
  );

  //? External
  sl.registerLazySingleton(() => Dio());
}
