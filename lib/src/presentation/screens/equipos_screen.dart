import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mante_equipos01/injection_container.dart';
import 'package:mante_equipos01/src/domain/entities/equipo.dart';
import 'package:mante_equipos01/src/presentation/bloc/equipos_bloc/equipos_bloc.dart';

class EquiposScreen extends StatelessWidget {
  const EquiposScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Equipos y Maquinarias')),
      // Usamos BlocProvider para crear y proporcionar el BLoC a este sub-árbol de widgets.
      // El BLoC se obtiene de nuestro service locator 'sl'.
      body: BlocProvider(
        create: (_) => sl<EquiposBloc>()..add(GetAllEquiposEvent()),
        child: BlocBuilder<EquiposBloc, EquiposState>(
          builder: (context, state) {
            if (state is EquiposLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is EquiposLoaded) {
              return ListView.builder(
                itemCount: state.equipos.length,
                itemBuilder: (context, index) {
                  final equipo = state.equipos[index];
                  return EquipoListItem(equipo: equipo);
                },
              );
            } else if (state is EquiposError) {
              return Center(
                child: Text(
                  'Error: ${state.message}',
                  style: const TextStyle(color: Colors.red),
                ),
              );
            }
            return const Center(child: Text('Iniciando...'));
          },
        ),
      ),
    );
  }
}

class EquipoListItem extends StatelessWidget {
  const EquipoListItem({super.key, required this.equipo});

  final Equipo equipo;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: CircleAvatar(child: Text(equipo.codigo.substring(0, 2))),
        title: Text('${equipo.marca} ${equipo.modelo}'),
        subtitle: Text('Dominio: ${equipo.dominio} - Año: ${equipo.anio}'),
        trailing: Chip(
          label: Text(
            equipo.estado,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
          backgroundColor:
              Colors.green, // Podrías cambiar el color según el estado
        ),
        onTap: () {
          // TODO: Implementar navegación a la pantalla de detalle del equipo.
        },
      ),
    );
  }
}
