import '../../domain/entities/calendar_event.dart';

abstract class CalendarRepository {
  Future<List<CalendarEvent>> getEvents({
    required DateTime startDate,
    required DateTime endDate,
  });
}
