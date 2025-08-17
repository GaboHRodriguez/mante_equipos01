part of 'equipos_bloc.dart';

abstract class EquiposEvent extends Equatable {
  const EquiposEvent();

  @override
  List<Object> get props => [];
}

class GetAllEquiposEvent extends EquiposEvent {}
