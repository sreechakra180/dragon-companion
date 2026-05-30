import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import '../../domain/entities/message.dart';
import '../../data/models/message_model.dart';
import '../../data/datasources/chat_local_datasource.dart';
import '../../../dragon/presentation/providers/dragon_state_updater.dart';
import '../../../../core/network/openai_service.dart';

final openAiServiceProvider = Provider<OpenAIService>((ref) {
  return OpenAIService(client: http.Client());
});

final chatLocalDataSourceProvider = Provider<ChatLocalDataSource>((ref) {
  return ChatLocalDataSource();
});

class ChatState {
  final List<Message> messages;
  final bool isLoading;
  final String? error;

  const ChatState({
    this.messages = const [],
    this.isLoading = false,
    this.error,
  });

  ChatState copyWith({
    List<Message>? messages,
    bool? isLoading,
    String? error,
  }) {
    return ChatState(
      messages: messages ?? this.messages,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class ChatProviderNotifier extends StateNotifier<ChatState> {
  final OpenAIService _openAiService;
  final DragonStateUpdater _dragonUpdater;
  final ChatLocalDataSource _localDataSource;

  ChatProviderNotifier(this._openAiService, this._dragonUpdater, this._localDataSource) : super(const ChatState()) {
    _loadHistory();
  }

  void _loadHistory() {
    final history = _localDataSource.getChatHistory();
    final messages = history.map((model) => Message(
      text: model.text,
      isUser: model.isUser,
    )).toList();
    
    state = state.copyWith(messages: messages);
  }

  Future<void> _saveMessage(Message msg) async {
    final model = MessageModel(text: msg.text, isUser: msg.isUser);
    await _localDataSource.saveMessage(model);
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    final userMessage = Message(text: text.trim(), isUser: true);
    state = state.copyWith(messages: List.from(state.messages)..add(userMessage), isLoading: true, error: null);
    
    await _saveMessage(userMessage);
    _dragonUpdater.handleMessageSent();

    try {
      final replyText = await _openAiService.sendMessage(userMessage.text, state.messages);
      
      final dragonMessage = Message(text: replyText, isUser: false);
      state = state.copyWith(
        messages: List.from(state.messages)..add(dragonMessage),
        isLoading: false,
      );
      await _saveMessage(dragonMessage);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      final errorMessage = Message(text: "Roar! Something went wrong: \${e.toString()}", isUser: false);
      state = state.copyWith(messages: List.from(state.messages)..add(errorMessage));
    }
  }
}

final chatProvider = StateNotifierProvider<ChatProviderNotifier, ChatState>((ref) {
  final openAiService = ref.read(openAiServiceProvider);
  final dragonUpdater = ref.read(dragonStateProvider.notifier);
  final localDataSource = ref.read(chatLocalDataSourceProvider);
  return ChatProviderNotifier(openAiService, dragonUpdater, localDataSource);
});
