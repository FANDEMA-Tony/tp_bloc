import 'package:equatable/equatable.dart';

/// L'ÉTAT représente la donnée à afficher dans l'UI
/// Il est immutable — on crée un nouvel état à chaque changement
class CounterState extends Equatable {
  final int counter;

  const CounterState({this.counter = 0});

  /// Crée un nouvel état avec une valeur modifiée (copyWith pattern)
  CounterState copyWith({int? counter}) {
    return CounterState(counter: counter ?? this.counter);
  }

  @override
  List<Object> get props => [counter];

  @override
  String toString() => 'CounterState(counter: $counter)';
}
