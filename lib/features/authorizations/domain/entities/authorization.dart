class Authorization {
  final int id;
  final String? companyName;
  final String? type;
  final String? authorizationNo;
  final String? endDate;
  final String? notes;
  final List<String> attachments;
  final List<Map<String, dynamic>> authorizationNumbers;
  final Map<String, dynamic>? client;
  final List<Map<String, dynamic>> lawyers;
  final String? createdAt;

  const Authorization({
    required this.id,
    this.companyName,
    this.type,
    this.authorizationNo,
    this.endDate,
    this.notes,
    this.attachments = const [],
    this.authorizationNumbers = const [],
    this.client,
    this.lawyers = const [],
    this.createdAt,
  });
}
