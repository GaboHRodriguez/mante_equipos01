// lib/src/domain/entities/equipo.dart

import 'package:equatable/equatable.dart';

class Equipo extends Equatable {
  final int id;
  final String codigo;
  final String marca; // En el dominio, puedes tener el nombre directamente
  final String modelo;
  final int anio;
  final String dominio;
  final String estado;

  const Equipo({
    required this.id,
    required this.codigo,
    required this.marca,
    required this.modelo,
    required this.anio,
    required this.dominio,
    required this.estado,
  });

  @override
  List<Object?> get props => [id, codigo, marca, modelo, anio, dominio, estado];
}
