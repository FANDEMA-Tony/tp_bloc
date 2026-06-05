import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/message.model.dart';
import '../services/auth.service.dart';
import '../services/openai.service.dart';
import 'chat_event.dart';
import 'chat_state.dart';

/// CHATBOT BLOC — toute la logique métier est ici
/// L'UI ne fait qu'envoyer des Events et écouter les States
class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final OpenAIService _openAIService;
  final AuthService _authService;

  ChatBloc({
    OpenAIService? openAIService,
    AuthService? authService,
  })  : _openAIService = openAIService ?? OpenAIService(),
        _authService = authService ?? AuthService(),
        super(const ChatInitial()) {
    on<ChatLoadUserEvent>(_onLoadUser);
    on<ChatSendMessageEvent>(_onSendMessage);
    on<ChatClearEvent>(_onClear);
  }

  /// Charger l'utilisateur et initialiser la conversation
  Future<void> _onLoadUser(
      ChatLoadUserEvent event, Emitter<ChatState> emit) async {
    final username = await _authService.getUsername();
    final welcomeMessage = Message(
      content:
          'Bonjour $username ! Je suis votre assistant IA 🤖\nComment puis-je vous aider ?',
      role: MessageRole.assistant,
    );
    emit(ChatLoaded(
      messages: [welcomeMessage],
      username: username,
    ));
  }

  /// Envoyer un message et appeler l'API OpenAI
  Future<void> _onSendMessage(
      ChatSendMessageEvent event, Emitter<ChatState> emit) async {
    if (state is! ChatLoaded) return;
    final currentState = state as ChatLoaded;

    // Ajouter le message utilisateur + activer l'indicateur de frappe
    final userMessage = Message(
      content: event.message,
      role: MessageRole.user,
    );
    final updatedMessages = [...currentState.messages, userMessage];

    emit(currentState.copyWith(
      messages: updatedMessages,
      isTyping: true,
    ));

    // Appel API OpenAI
    final response = await _openAIService.sendMessage(updatedMessages);

    // Ajouter la réponse de l'assistant
    final assistantMessage = Message(
      content: response,
      role: MessageRole.assistant,
    );

    emit(currentState.copyWith(
      messages: [...updatedMessages, assistantMessage],
      isTyping: false,
    ));
  }

  /// Effacer la conversation
  Future<void> _onClear(
      ChatClearEvent event, Emitter<ChatState> emit) async {
    if (state is! ChatLoaded) return;
    final currentState = state as ChatLoaded;
    final welcomeMessage = Message(
      content:
          'Nouvelle conversation démarrée 🤖\nComment puis-je vous aider ?',
      role: MessageRole.assistant,
    );
    emit(currentState.copyWith(
      messages: [welcomeMessage],
      isTyping: false,
    ));
  }
}
