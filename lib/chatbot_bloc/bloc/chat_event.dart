import 'package:equatable/equatable.dart';

/// Événements du Chatbot BLoC
abstract class ChatEvent extends Equatable {
  const ChatEvent();

  @override
  List<Object> get props => [];
}

/// Envoyer un message utilisateur
class ChatSendMessageEvent extends ChatEvent {
  final String message;
  const ChatSendMessageEvent(this.message);

  @override
  List<Object> get props => [message];
}

/// Effacer la conversation
class ChatClearEvent extends ChatEvent {
  const ChatClearEvent();
}

/// Charger le username
class ChatLoadUserEvent extends ChatEvent {
  const ChatLoadUserEvent();
}
