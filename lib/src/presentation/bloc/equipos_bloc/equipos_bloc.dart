import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mante_equipos01/src/core/error/failures.dart';
import 'package:mante_equipos01/src/core/usecases/usecase.dart';
import 'package:mante_equipos01/src/domain/entities/equipo.dart';
import 'package:mante_equipos01/src/domain/usecases/get_all_equipos.dart';

part 'equipos_event.dart';
part 'equipos_state.dart';

const String SERVER_FAILURE_MESSAGE = 'Error del Servidor';
const String UNEXPECTED_ERROR =
    'Error inesperado. Por favor, intente de nuevo.';

class EquiposBloc extends Bloc<EquiposEvent, EquiposState> {
  final GetAllEquipos getAllEquipos;

  EquiposBloc({required this.getAllEquipos}) : super(EquiposInitial()) {
    on<GetAllEquiposEvent>((event, emit) async {
      emit(EquiposLoading());
      final failureOrEquipos = await getAllEquipos(NoParams());
      emit(
        failureOrEquipos.fold(
          (failure) => EquiposError(message: _mapFailureToMessage(failure)),
          (equipos) => EquiposLoaded(equipos: equipos),
        ),
      );
    });
  }

  String _mapFailureToMessage(Failure failure) {
    // Por ahora solo manejamos un tipo de error, pero esto es escalable.
    switch (failure.runtimeType) {
      case ServerFailure:
        return SERVER_FAILURE_MESSAGE;
      default:
        return UNEXPECTED_ERROR;
    }
  }
}
