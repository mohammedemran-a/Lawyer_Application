class Contract {
  final int id;
  final String title;
  final String? contractType;
  final String? status;
  final String? content;
  final String? startDate;
  final String? endDate;
  final String? renewalDate;
  final String? signedAt;
  final String? value;
  final Map<String, dynamic> paymentSchedule;
  final String? electronicSignature;
  final String? notes;
  final List<String> files;
  final int filesCount;
  final int? versionsCount;
  final int? auditLogsCount;
  final String? createdAt;
  final String? updatedAt;
  final Map<String, dynamic>? client;
  final Map<String, dynamic>? assignedLawyer;
  final Map<String, dynamic>? template;
  final List<Map<String, dynamic>> tags;
  final Map<String, dynamic>? currentWorkflow;
  final Map<String, dynamic>? currentVersion;

  const Contract({
    required this.id,
    required this.title,
    this.contractType,
    this.status,
    this.content,
    this.startDate,
    this.endDate,
    this.renewalDate,
    this.signedAt,
    this.value,
    this.paymentSchedule = const {},
    this.electronicSignature,
    this.notes,
    this.files = const [],
    this.filesCount = 0,
    this.versionsCount,
    this.auditLogsCount,
    this.createdAt,
    this.updatedAt,
    this.client,
    this.assignedLawyer,
    this.template,
    this.tags = const [],
    this.currentWorkflow,
    this.currentVersion,
  });
}
