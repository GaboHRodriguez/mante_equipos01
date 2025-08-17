// lib/src/data/models/equipo_model.dart

import 'package:mante_equipos01/src/domain/entities/equipo.dart';

class EquipoModel extends Equipo {
  EquipoModel({
    required super.id,
    required super.codigo,
    required super.marca,
    required super.modelo,
    required super.anio,
    required super.dominio,
    required super.estado,
  });

  factory EquipoModel.fromJson(Map<String, dynamic> json) {
    return EquipoModel(
      id: int.parse(json['id'].toString()),
      codigo: json['codigo'] as String,
      // Suponiendo que la API te devuelve los nombres con un JOIN
      marca: json['marca_nombre'] as String,
      modelo: json['modelo_nombre'] as String,
      anio: int.tryParse(json['anio'].toString()) ?? 0,
      dominio: json['dominio'] as String? ?? '',
      estado: json['estado_nombre'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'codigo': codigo,
      'marca_nombre': marca,
      'modelo_nombre': modelo,
      'anio': anio,
      'dominio': dominio,
      'estado_nombre': estado,
    };
  }
}
