import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../../../core/error/exceptions.dart';
import '../models/calendar_event_model.dart';

abstract class CalendarRemoteDataSource {
  Future<List<CalendarEventModel>> getEvents({
    required DateTime startDate,
    required DateTime endDate,
  });
}

class CalendarRemoteDataSourceImpl implements CalendarRemoteDataSource {
  final ApiClient _client;
  const CalendarRemoteDataSourceImpl(this._client);

  @override
  Future<List<CalendarEventModel>> getEvents({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      final response = await _client.dio.get(
        ApiEndpoints.calendar,
        queryParameters: {
          'start_date': startDate.toIso8601String(),
          'end_date': endDate.toIso8601String(),
        },
      );
      if (response.statusCode == 200) {
        final List data = response.data['data'];
        return data.map((e) => CalendarEventModel.fromJson(e)).toList();
      }
      throw ServerException(message: 'فشل جلب بيانات التقويم');
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
