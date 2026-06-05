import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/message.model.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class OpenAIService {
  static const String _baseUrl = 'https://api.openai.com/v1/chat/completions';
  static String get _apiKey => dotenv.env['OPENAI_API_KEY'] ?? '';
  static const String _systemPrompt =
      'Tu es un assistant intelligent, utile et bienveillant. '
      'Tu réponds toujours de façon claire, concise et professionnelle. '
      'Tu es développé dans le cadre du TP BLoC - DWM ENSET 2026.';

  Future<String> sendMessage(List<Message> history) async {
    try {
      final messages = [
        {'role': 'system', 'content': _systemPrompt},
        ...history.map((m) => m.toJson()),
      ];
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': _model,
          'messages': messages,
          'max_tokens': 1000,
          'temperature': 0.7,
        }),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(utf8.decode(response.bodyBytes));
        return data['choices'][0]['message']['content'].toString().trim();
      } else {
        final error = jsonDecode(response.body);
        return 'Erreur API (${response.statusCode}): ${error['error']['message']}';
      }
    } catch (e) {
      return 'Erreur de connexion : $e';
    }
  }
}
