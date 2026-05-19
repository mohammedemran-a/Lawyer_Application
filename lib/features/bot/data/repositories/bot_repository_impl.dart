import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/repositories/bot_repository.dart';
import '../data_sources/bot_remote_data_source.dart';

class BotRepositoryImpl implements BotRepository {
  final BotRemoteDataSource _dataSource;
  const BotRepositoryImpl(this._dataSource);

  @override
  Future<String> sendMessage(String question) async {
    try {
      return await _dataSource.sendMessage(question);
    } on UnauthorizedException {
      throw const UnauthorizedFailure();
    } on ServerException catch (e) {
      throw ServerFailure(message: e.message, statusCode: e.statusCode);
    } on NetworkException {
      throw const NetworkFailure();
    }
  }
}
