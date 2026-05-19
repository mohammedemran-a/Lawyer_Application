import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/providers/core_providers.dart';
import '../../data/data_sources/bot_remote_data_source.dart';
import '../../data/repositories/bot_repository_impl.dart';
import '../../domain/repositories/bot_repository.dart';
import '../../domain/usecases/send_message.dart';

// ─── Providers للطبقات ───────────────────────────────────────────────────────

final botRemoteDataSourceProvider = Provider<BotRemoteDataSource>((ref) {
  return BotRemoteDataSource(ref.watch(apiClientProvider));
});

final botRepositoryProvider = Provider<BotRepository>((ref) {
  return BotRepositoryImpl(ref.watch(botRemoteDataSourceProvider));
});

final sendMessageUseCaseProvider = Provider<SendMessageUseCase>((ref) {
  return SendMessageUseCase(ref.watch(botRepositoryProvider));
});

// ─── Message Model ────────────────────────────────────────────────────────────

class ChatMessage {
  final String text;
  final bool isUser;
  const ChatMessage({required this.text, required this.isUser});
}

// ─── Bot State ────────────────────────────────────────────────────────────────

class BotState {
  final List<ChatMessage> messages;
  final bool isLoading;

  const BotState({this.messages = const [], this.isLoading = false});

  BotState copyWith({List<ChatMessage>? messages, bool? isLoading}) {
    return BotState(
      messages: messages ?? this.messages,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

// ─── Bot Notifier ─────────────────────────────────────────────────────────────

class BotNotifier extends StateNotifier<BotState> {
  final SendMessageUseCase _sendMessage;

  BotNotifier(this._sendMessage) : super(const BotState());

  Future<void> send(String question) async {
    if (question.trim().isEmpty) return;

    state = state.copyWith(
      messages: [...state.messages, ChatMessage(text: question, isUser: true)],
      isLoading: true,
    );

    try {
      final reply = await _sendMessage(question.trim());
      state = state.copyWith(
        messages: [...state.messages, ChatMessage(text: reply, isUser: false)],
        isLoading: false,
      );
    } on Failure catch (e) {
      state = state.copyWith(
        messages: [
          ...state.messages,
          ChatMessage(text: e.message, isUser: false),
        ],
        isLoading: false,
      );
    } catch (_) {
      state = state.copyWith(
        messages: [
          ...state.messages,
          const ChatMessage(
            text: 'حدث خطأ، يرجى المحاولة مجدداً',
            isUser: false,
          ),
        ],
        isLoading: false,
      );
    }
  }

  void clearChat() => state = const BotState();
}

// ─── Main Bot Provider ────────────────────────────────────────────────────────

final botProvider = StateNotifierProvider<BotNotifier, BotState>((ref) {
  return BotNotifier(ref.watch(sendMessageUseCaseProvider));
});
