// lib/src/domain/repositories/equipo_repository.dart

import 'package:dartz/dartz.dart';
import 'package:mante_equipos01/src/core/error/failures.dart';
import 'package:mante_equipos01/src/domain/entities/equipo.dart';

abstract class EquipoRepository {
  Future<Either<Failure, List<Equipo>>> getEquipos();
}
