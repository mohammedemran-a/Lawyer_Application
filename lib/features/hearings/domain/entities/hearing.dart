class Hearing {
  final int id;
  final int? conter;
  final String? hearingDatetime;
  final String? opponentName;
  final String? caseSubject;
  final String? judgeName;
  final String? decision;
  final String? requiredAction;
  final String? clientRequired;
  final String? postponedTo;
  final String? notes;
  final Map<String, dynamic>? legalCase;
  final Map<String, dynamic>? court;
  final List<Map<String, dynamic>> lawyers;

  const Hearing({
    required this.id,
    this.conter,
    this.hearingDatetime,
    this.opponentName,
    this.caseSubject,
    this.judgeName,
    this.decision,
    this.requiredAction,
    this.clientRequired,
    this.postponedTo,
    this.notes,
    this.legalCase,
    this.court,
    this.lawyers = const [],
  });
}
