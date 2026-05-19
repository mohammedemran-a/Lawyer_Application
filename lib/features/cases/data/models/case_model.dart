import '../../domain/entities/case.dart';

class CaseModel extends Case {
  const CaseModel({
    required super.id,
    required super.caseNumber,
    super.title,
    super.category,
    super.status,
    super.clientRole,
    super.opponentName,
    super.officeFileNo,
    super.receivedAt,
    super.endedAt,
    super.caseNote,
    super.client,
    super.court,
    super.lawyers,
  });

  factory CaseModel.fromJson(Map<String, dynamic> json) {
    return CaseModel(
      id: json['id'] as int,
      caseNumber: json['case_number'] as String,
      title: json['title'] as String?,
      category: json['category'] as String?,
      status: json['status'] as String?,
      clientRole: json['client_role'] as String?,
      opponentName: json['opponent_name'] as String?,
      officeFileNo: json['office_file_no'] as String?,
      receivedAt: json['received_at'] as String?,
      endedAt: json['ended_at'] as String?,
      caseNote: json['case_note'] as String?,
      client: json['client'] as Map<String, dynamic>?,
      court: json['court'] as Map<String, dynamic>?,
      lawyers: List<Map<String, dynamic>>.from(json['lawyers'] ?? []),
    );
  }
}
