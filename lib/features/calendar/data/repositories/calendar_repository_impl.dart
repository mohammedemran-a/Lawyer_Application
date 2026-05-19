import '../../../../core/error/failures.dart';
import '../../domain/entities/calendar_event.dart';
import '../../domain/repositories/calendar_repository.dart';
import '../data_sources/calendar_remote_data_source.dart';

class CalendarRepositoryImpl implements CalendarRepository {
  final CalendarRemoteDataSource _dataSource;
  const CalendarRepositoryImpl(this._dataSource);

  @override
  Future<List<CalendarEvent>> getEvents({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      return await _dataSource.getEvents(
        startDate: startDate,
        endDate: endDate,
      );
    } catch (e) {
      throw ServerFailure(message: e.toString());
    }
  }
}
