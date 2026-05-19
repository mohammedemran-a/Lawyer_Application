import 'package:dio/dio.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../../../core/error/exceptions.dart';
import '../models/task_model.dart';

class TasksRemoteDataSource {
  final ApiClient _client;
  const TasksRemoteDataSource(this._client);

  Future<List<TaskModel>> getTasks({String? status, String? search}) async {
    try {
      final response = await _client.dio.get(
        ApiEndpoints.tasks,
        queryParameters: {
          if (status != null) 'status': status,
          if (search != null) 'search': search,
        },
      );

      // الـ API يُرجع list مباشرة (بدون data wrapper)
      final List data =
          response.data is List ? response.data : response.data['data'] ?? [];

      return data.map((e) => TaskModel.fromJson(e)).toList();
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

  Future<TaskModel> getTaskById(int id) async {
    try {
      final response = await _client.dio.get(ApiEndpoints.taskById(id));
      final data = response.data is Map ? response.data : response.data['data'];
      return TaskModel.fromJson(data);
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

  Future<TaskModel> updateTaskStatus(int id, String status) async {
    try {
      final response = await _client.dio.put(
        ApiEndpoints.taskById(id),
        data: {'status': status},
      );
      final data = response.data is Map ? response.data : response.data['data'];
      return TaskModel.fromJson(data);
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
