import 'package:dio/dio.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../../../core/error/exceptions.dart';
import '../models/contract_model.dart';

class ContractsRemoteDataSource {
  final ApiClient _client;
  const ContractsRemoteDataSource(this._client);

  Future<List<ContractModel>> getContracts({
    String? status,
    String? contractType,
    String? search,
    bool expiringSoon = false,
    int page = 1,
  }) async {
    try {
      final response = await _client.dio.get(
        ApiEndpoints.contracts,
        queryParameters: {
          if (status != null) 'status': status,
          if (contractType != null) 'contract_type': contractType,
          if (search != null) 'search': search,
          if (expiringSoon) 'expiring_soon': true,
          'page': page,
          'per_page': 15,
        },
      );
      final List data = response.data['data'] ?? [];
      return data.map((e) => ContractModel.fromJson(e)).toList();
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) throw const UnauthorizedException();
      final message =
          e.response?.data?['message'] as String? ?? 'حدث خطأ غير متوقع';
      throw ServerException(
        message: message,
        statusCode: e.response?.statusCode,
      );
    } catch (_) {
      throw const NetworkException();
    }
  }

  Future<ContractModel> getContractById(int id) async {
    try {
      final response = await _client.dio.get(ApiEndpoints.contractById(id));
      return ContractModel.fromJson(response.data['data'] ?? response.data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) throw const UnauthorizedException();
      final message =
          e.response?.data?['message'] as String? ?? 'حدث خطأ غير متوقع';
      throw ServerException(
        message: message,
        statusCode: e.response?.statusCode,
      );
    } catch (_) {
      throw const NetworkException();
    }
  }
}
