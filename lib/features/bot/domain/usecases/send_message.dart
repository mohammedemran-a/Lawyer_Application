import '../repositories/bot_repository.dart';

class SendMessageUseCase {
  final BotRepository _repository;
  const SendMessageUseCase(this._repository);

  Future<String> call(String question) => _repository.sendMessage(question);
}
