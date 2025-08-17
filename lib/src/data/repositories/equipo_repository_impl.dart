// lib/src/data/repositories/equipo_repository_impl.dart

import 'package:dartz/dartz.dart';
import 'package:mante_equipos01/src/core/error/exceptions.dart';
import 'package:mante_equipos01/src/core/error/failures.dart';
import 'package:mante_equipos01/src/data/datasources/equipo_remote_datasource.dart';
import 'package:mante_equipos01/src/domain/entities/equipo.dart';
import 'package:mante_equipos01/src/domain/repositories/equipo_repository.dart';

class EquipoRepositoryImpl implements EquipoRepository {
  final EquipoRemoteDataSource remoteDataSource;

  EquipoRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Equipo>>> getEquipos() async {
    try {
      final remoteEquipos = await remoteDataSource.getEquipos();
      return Right(remoteEquipos);
    } on ServerException {
      return Left(ServerFailure());
    }
  }
}
