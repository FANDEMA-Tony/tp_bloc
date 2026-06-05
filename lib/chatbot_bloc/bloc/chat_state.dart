import 'package:equatable/equatable.dart';
import '../models/message.model.dart';

/// États possibles du Chatbot
abstract class ChatState extends Equatable {
  const ChatState();

  @override
  List<Object> get props => [];
}

/// État initial — chargement
class ChatInitial extends ChatState {
  const ChatInitial();
}

/// État normal — messages chargés
class ChatLoaded extends ChatState {
  final List<Message> messages;
  final bool isTyping;
  final String username;

  const ChatLoaded({
    required this.messages,
    this.isTyping = false,
    this.username = 'Utilisateur',
  });

  ChatLoaded copyWith({
    List<Message>? messages,
    bool? isTyping,
    String? username,
  }) {
    return ChatLoaded(
      messages: messages ?? this.messages,
      isTyping: isTyping ?? this.isTyping,
      username: username ?? this.username,
    );
  }

  @override
  List<Object> get props => [messages, isTyping, username];
}

/// État erreur
class ChatError extends ChatState {
  final String message;
  const ChatError(this.message);

  @override
  List<Object> get props => [message];
}
