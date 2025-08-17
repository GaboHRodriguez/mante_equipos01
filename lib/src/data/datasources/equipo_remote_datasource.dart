// lib/src/data/datasources/equipo_remote_datasource.dart

import 'package:dio/dio.dart';
import 'package:mante_equipos01/src/core/error/exceptions.dart';
import 'package:mante_equipos01/src/data/models/equipo_model.dart';

abstract class EquipoRemoteDataSource {
  /// Llama al endpoint de la API para obtener los equipos.
  ///
  /// Lanza una [ServerException] para todos los códigos de error.
  Future<List<EquipoModel>> getEquipos();
}

class EquipoRemoteDataSourceImpl implements EquipoRemoteDataSource {
  final Dio client;

  EquipoRemoteDataSourceImpl({required this.client});

  @override
  Future<List<EquipoModel>> getEquipos() async {
    // NOTA: Usamos 10.0.2.2 para que el emulador de Android pueda acceder al 'localhost' de tu PC.
    // Si usas un dispositivo físico, reemplázalo con la IP de tu PC en la red local (ej: http://192.168.1.100/...).
    const url = 'http://10.0.2.2/mante_equipos_api/api/equipo/read.php';

    try {
      final response = await client.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = response.data['records'];
        return jsonList.map((json) => EquipoModel.fromJson(json)).toList();
      } else {
        // Si el servidor responde con un código de error (404, 500, etc.)
        throw ServerException();
      }
    } on DioException {
      // Si hay un error de red (sin conexión, no se encuentra el host, etc.)
      throw ServerException();
    }
  }
}
