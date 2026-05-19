import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../../../core/error/exceptions.dart';
import '../models/law_model.dart';

abstract class LawsRemoteDataSource {
  Future<List<LawModel>> getLaws({
    String? category,
    String? search,
    int page = 1,
  });
  Future<LawModel> getLawById(int id);
}

class LawsRemoteDataSourceImpl implements LawsRemoteDataSource {
  final ApiClient _client;
  const LawsRemoteDataSourceImpl(this._client);

  @override
  Future<List<LawModel>> getLaws({
    String? category,
    String? search,
    int page = 1,
  }) async {
    try {
      final response = await _client.dio.get(
        ApiEndpoints.laws,
        queryParameters: {
          if (category != null) 'category': category,
          if (search != null) 'search': search,
          'page': page,
        },
      );
      if (response.statusCode == 200) {
        final List data = response.data['data'];
        return data.map((e) => LawModel.fromJson(e)).toList();
      }
      throw ServerException(
        message: 'فشل جلب القوانين',
        statusCode: response.statusCode,
      );
    } on UnauthorizedException {
      rethrow;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<LawModel> getLawById(int id) async {
    try {
      final response = await _client.dio.get(ApiEndpoints.lawById(id));
      if (response.statusCode == 200) {
        return LawModel.fromJson(response.data['data']);
      }
      throw ServerException(
        message: 'فشل جلب تفاصيل القانون',
        statusCode: response.statusCode,
      );
    } on UnauthorizedException {
      rethrow;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
