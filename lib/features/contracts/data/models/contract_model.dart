import '../../domain/entities/contract.dart';

class ContractModel extends Contract {
  const ContractModel({
    required super.id,
    required super.title,
    super.contractType,
    super.status,
    super.content,
    super.startDate,
    super.endDate,
    super.renewalDate,
    super.signedAt,
    super.value,
    super.paymentSchedule,
    super.electronicSignature,
    super.notes,
    super.files,
    super.filesCount,
    super.versionsCount,
    super.auditLogsCount,
    super.createdAt,
    super.updatedAt,
    super.client,
    super.assignedLawyer,
    super.template,
    super.tags,
    super.currentWorkflow,
    super.currentVersion,
  });

  factory ContractModel.fromJson(Map<String, dynamic> json) {
    return ContractModel(
      id: json['id'] as int,
      title: json['title'] as String? ?? 'عقد',
      contractType: json['contract_type'] as String?,
      status: json['status'] as String?,
      content: json['content'] as String?,
      startDate: json['start_date'] as String?,
      endDate: json['end_date'] as String?,
      renewalDate: json['renewal_date'] as String?,
      signedAt: json['signed_at'] as String?,
      value: json['value']?.toString(),
      paymentSchedule: _mapFromJson(json['payment_schedule']),
      electronicSignature: json['electronic_signature'] as String?,
      notes: json['notes'] as String?,
      files: List<String>.from(json['files'] ?? []),
      filesCount: json['files_count'] as int? ?? 0,
      versionsCount: json['versions_count'] as int?,
      auditLogsCount: json['audit_logs_count'] as int?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      client: json['client'] as Map<String, dynamic>?,
      assignedLawyer: json['assigned_lawyer'] as Map<String, dynamic>?,
      template: json['template'] as Map<String, dynamic>?,
      tags: List<Map<String, dynamic>>.from(json['tags'] ?? []),
      currentWorkflow: json['current_workflow'] as Map<String, dynamic>?,
      currentVersion: json['current_version'] as Map<String, dynamic>?,
    );
  }

  static Map<String, dynamic> _mapFromJson(dynamic value) {
    if (value is Map<String, dynamic>) {
      return value;
    }

    if (value is Map) {
      return Map<String, dynamic>.from(value);
    }

    return {};
  }
}
