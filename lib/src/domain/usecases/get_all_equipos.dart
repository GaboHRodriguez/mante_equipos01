// lib/src/domain/usecases/get_all_equipos.dart

import 'package:dartz/dartz.dart';
import 'package:mante_equipos01/src/core/error/failures.dart';
import 'package:mante_equipos01/src/core/usecases/usecase.dart';
import 'package:mante_equipos01/src/domain/entities/equipo.dart';
import 'package:mante_equipos01/src/domain/repositories/equipo_repository.dart';

class GetAllEquipos implements UseCase<List<Equipo>, NoParams> {
  final EquipoRepository repository;

  GetAllEquipos(this.repository);

  @override
  Future<Either<Failure, List<Equipo>>> call(NoParams params) async {
    return await repository.getEquipos();
  }
}
