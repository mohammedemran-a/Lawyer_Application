import 'package:dio/dio.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../../../core/storage/token_storage.dart';
import '../../../../core/error/exceptions.dart';
import '../models/user_model.dart';

class AuthRemoteDataSource {
  final ApiClient _client;
  const AuthRemoteDataSource(this._client);

  Future<UserModel> login(
    String email,
    String password, {
    String? userType,
  }) async {
    try {
      final response = await _client.dio.post(
        ApiEndpoints.login,
        data: {
          'email': email,
          'password': password,
          if (userType != null) 'user_type': userType,
        },
      );

      final token = response.data['token'] as String;
      final userJson = response.data['user'] as Map<String, dynamic>;

      await TokenStorage.saveToken(token);
      await TokenStorage.saveUser(userJson);

      return UserModel.fromJson(userJson);
    } on DioException catch (e) {
      // 401 أثناء الـ login = بيانات خاطئة وليس انتهاء جلسة
      final message =
          e.response?.data?['message'] as String? ??
          (e.response?.statusCode == 401
              ? 'البريد الإلكتروني أو كلمة المرور غير صحيحة'
              : 'حدث خطأ غير متوقع');
      throw ServerException(
        message: message,
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      if (e is ServerException) rethrow;
      throw const NetworkException();
    }
  }

  Future<void> logout() async {
    try {
      await _client.dio.post(ApiEndpoints.logout);
    } catch (_) {
      // نتجاهل أخطاء الـ logout ونمسح التوكن دائماً
    } finally {
      await TokenStorage.clear();
    }
  }

  Future<void> updateFcmToken(String token) async {
    try {
      await _client.dio.post(
        ApiEndpoints.deviceToken,
        data: {
          'token': token,
          'device_type': 'android', // Or use a dynamic value if needed
        },
      );
    } catch (e) {
      // Silent error for FCM token update
    }
  }
}
