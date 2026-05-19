import '../../domain/entities/hearing.dart';

class HearingModel extends Hearing {
  const HearingModel({
    required super.id,
    super.conter,
    super.hearingDatetime,
    super.opponentName,
    super.caseSubject,
    super.judgeName,
    super.decision,
    super.requiredAction,
    super.clientRequired,
    super.postponedTo,
    super.notes,
    super.legalCase,
    super.court,
    super.lawyers,
  });

  factory HearingModel.fromJson(Map<String, dynamic> json) {
    return HearingModel(
      id: json['id'] as int,
      conter: json['conter'] as int?,
      hearingDatetime: json['hearing_datetime'] as String?,
      opponentName: json['opponent_name'] as String?,
      caseSubject: json['case_subject'] as String?,
      judgeName: json['judge_name'] as String?,
      decision: json['decision'] as String?,
      requiredAction: json['required_action'] as String?,
      clientRequired: json['client_required'] as String?,
      postponedTo: json['postponed_to'] as String?,
      notes: json['notes'] as String?,
      legalCase: json['case'] as Map<String, dynamic>?,
      court: json['court'] as Map<String, dynamic>?,
      lawyers: List<Map<String, dynamic>>.from(json['lawyers'] ?? []),
    );
  }
}
