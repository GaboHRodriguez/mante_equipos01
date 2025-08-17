part of 'equipos_bloc.dart';

abstract class EquiposState extends Equatable {
  const EquiposState();

  @override
  List<Object> get props => [];
}

class EquiposInitial extends EquiposState {}

class EquiposLoading extends EquiposState {}

class EquiposLoaded extends EquiposState {
  final List<Equipo> equipos;

  const EquiposLoaded({required this.equipos});

  @override
  List<Object> get props => [equipos];
}

class EquiposError extends EquiposState {
  final String message;

  const EquiposError({required this.message});

  @override
  List<Object> get props => [message];
}
