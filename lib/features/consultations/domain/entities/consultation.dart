class Consultation {
  final int id;
  final String title;
  final String? subject;
  final String? type;
  final String? status;
  final String? stage;
  final String? content;
  final String? summary;
  final String? consultationDate;
  final int? durationMinutes;
  final String? costPerMinute;
  final String? totalCost;
  final String? invoiceNumber;
  final String? invoiceDate;
  final String? paymentStatus;
  final String? paymentMethod;
  final String? paidAt;
  final String? videoPlatform;
  final String? videoLink;
  final String? meetingId;
  final String? zoomMeetingId;
  final String? zoomJoinUrl;
  final String? zoomStartUrl;
  final String? zoomPassword;
  final String? electronicSignature;
  final String? signedAt;
  final List<dynamic> printConditions;
  final bool isFromWebsite;
  final bool reminderSent;
  final String? reminderSentAt;
  final String? notes;
  final int? timersCount;
  final int? auditLogsCount;
  final String? createdAt;
  final String? updatedAt;
  final Map<String, dynamic>? client;
  final Map<String, dynamic>? assignedLawyer;
  final Map<String, dynamic>? template;
  final List<Map<String, dynamic>> tags;

  const Consultation({
    required this.id,
    required this.title,
    this.subject,
    this.type,
    this.status,
    this.stage,
    this.content,
    this.summary,
    this.consultationDate,
    this.durationMinutes,
    this.costPerMinute,
    this.totalCost,
    this.invoiceNumber,
    this.invoiceDate,
    this.paymentStatus,
    this.paymentMethod,
    this.paidAt,
    this.videoPlatform,
    this.videoLink,
    this.meetingId,
    this.zoomMeetingId,
    this.zoomJoinUrl,
    this.zoomStartUrl,
    this.zoomPassword,
    this.electronicSignature,
    this.signedAt,
    this.printConditions = const [],
    this.isFromWebsite = false,
    this.reminderSent = false,
    this.reminderSentAt,
    this.notes,
    this.timersCount,
    this.auditLogsCount,
    this.createdAt,
    this.updatedAt,
    this.client,
    this.assignedLawyer,
    this.template,
    this.tags = const [],
  });
}
