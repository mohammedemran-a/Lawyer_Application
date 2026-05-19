enum CalendarEventType { hearing, appointment }

class CalendarEvent {
  final int id;
  final CalendarEventType type;
  final String title;
  final DateTime datetime;
  final String description;
  final String status;
  final String? location;
  final int? relatedId;

  CalendarEvent({
    required this.id,
    required this.type,
    required this.title,
    required this.datetime,
    required this.description,
    required this.status,
    this.location,
    this.relatedId,
  });
}
