import 'package:equatable/equatable.dart';

/// Les ÉVÉNEMENTS représentent les actions utilisateur
/// Ils sont envoyés au BLoC via bloc.add(event)
abstract class CounterEvent extends Equatable {
  const CounterEvent();

  @override
  List<Object> get props => [];
}

/// Événement : incrémenter le compteur
class CounterIncrementEvent extends CounterEvent {
  const CounterIncrementEvent();
}

/// Événement : décrémenter le compteur
class CounterDecrementEvent extends CounterEvent {
  const CounterDecrementEvent();
}

/// Événement : remettre à zéro
class CounterResetEvent extends CounterEvent {
  const CounterResetEvent();
}
