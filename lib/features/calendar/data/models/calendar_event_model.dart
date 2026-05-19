import '../../domain/entities/calendar_event.dart';

class CalendarEventModel extends CalendarEvent {
  CalendarEventModel({
    required super.id,
    required super.type,
    required super.title,
    required super.datetime,
    required super.description,
    required super.status,
    super.location,
    super.relatedId,
  });

  factory CalendarEventModel.fromJson(Map<String, dynamic> json) {
    return CalendarEventModel(
      id: json['id'],
      type: json['type'] == 'hearing' 
          ? CalendarEventType.hearing 
          : CalendarEventType.appointment,
      title: json['title'],
      datetime: DateTime.parse(json['datetime']),
      description: json['description'] ?? '',
      status: json['status'] ?? '',
      location: json['location'],
      relatedId: json['related_id'],
    );
  }
}
