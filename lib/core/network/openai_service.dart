import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../features/chat/domain/entities/message.dart';
import '../constants/app_constants.dart';

class ServerException implements Exception {
  final String message;
  ServerException(this.message);
}

class OpenAIService {
  final http.Client client;
  
  // Ideally, this key should be injected via environment variables (e.g., flutter_dotenv)
  // Hardcoded here for the MVP architecture scaffolding. User should replace this.
  final String apiKey;

  OpenAIService({
    required this.client,
    this.apiKey = 'YOUR_OPENAI_API_KEY', // Replace with real key
  });

  Future<String> sendMessage(String message, List<Message> history) async {
    const String url = 'https://api.openai.com/v1/chat/completions';

    // Build the messages payload
    final List<Map<String, String>> messagesPayload = [];
    
    // Add system prompt
    messagesPayload.add({
      'role': 'system',
      'content': 'You are a friendly, growing pet dragon. Respond to the user with short, playful sentences.',
    });

    // Add recent history to maintain context (limiting to maxHistoryLength)
    final recentHistory = history.length > AppConstants.maxHistoryLength
        ? history.sublist(history.length - AppConstants.maxHistoryLength)
        : history;
        
    for (final msg in recentHistory) {
      messagesPayload.add({
        'role': msg.isUser ? 'user' : 'assistant',
        'content': msg.text,
      });
    }

    // Add user's current message
    messagesPayload.add({
      'role': 'user',
      'content': message,
    });

    try {
      final response = await client.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $apiKey',
        },
        body: jsonEncode({
          'model': AppConstants.openAiModel, // gpt-4o-mini
          'messages': messagesPayload,
          'temperature': 0.8,
        }),
      );

      if (response.statusCode == 200) {
        final decodedBody = utf8.decode(response.bodyBytes);
        final Map<String, dynamic> jsonResponse = jsonDecode(decodedBody);
        
        if (jsonResponse.containsKey('choices') && (jsonResponse['choices'] as List).isNotEmpty) {
          final choice = jsonResponse['choices'][0];
          if (choice.containsKey('message') && choice['message'].containsKey('content')) {
            return choice['message']['content'].toString().trim();
          }
        }
        throw ServerException('Invalid response format from OpenAI API.');
      } else {
        // Handle API errors (e.g., 401 Unauthorized, 429 Too Many Requests)
        final Map<String, dynamic> errorResponse = jsonDecode(response.body);
        final errorMessage = errorResponse['error']?['message'] ?? 'Unknown Error';
        throw ServerException('OpenAI API Error ${response.statusCode}: $errorMessage');
      }
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException('Failed to connect to OpenAI API: ${e.toString()}');
    }
  }
}
