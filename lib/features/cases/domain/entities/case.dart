class Case {
  final int id;
  final String caseNumber;
  final String? title;
  final String? category;
  final String? status;
  final String? clientRole;
  final String? opponentName;
  final String? officeFileNo;
  final String? receivedAt;
  final String? endedAt;
  final String? caseNote;
  final Map<String, dynamic>? client;
  final Map<String, dynamic>? court;
  final List<Map<String, dynamic>> lawyers;

  const Case({
    required this.id,
    required this.caseNumber,
    this.title,
    this.category,
    this.status,
    this.clientRole,
    this.opponentName,
    this.officeFileNo,
    this.receivedAt,
    this.endedAt,
    this.caseNote,
    this.client,
    this.court,
    this.lawyers = const [],
  });
}
