import 'package:flutter_bloc/flutter_bloc.dart';
import 'counter_event.dart';
import 'counter_state.dart';

/// Le BLOC = Business Logic Component
/// ✅ Toute la logique applicative est ICI, séparée de l'UI
/// L'UI envoie des Events → le BLoC produit des States
class CounterBloc extends Bloc<CounterEvent, CounterState> {
  /// État initial : compteur à 0
  CounterBloc() : super(const CounterState()) {
    /// Gestionnaire : Incrémenter
    on<CounterIncrementEvent>((event, emit) {
      emit(state.copyWith(counter: state.counter + 1));
    });

    /// Gestionnaire : Décrémenter
    on<CounterDecrementEvent>((event, emit) {
      emit(state.copyWith(counter: state.counter - 1));
    });

    /// Gestionnaire : Reset
    on<CounterResetEvent>((event, emit) {
      emit(const CounterState(counter: 0));
    });
  }
}
