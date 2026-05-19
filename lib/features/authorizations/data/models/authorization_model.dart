import '../../domain/entities/authorization.dart';

class AuthorizationModel extends Authorization {
  const AuthorizationModel({
    required super.id,
    super.companyName,
    super.type,
    super.authorizationNo,
    super.endDate,
    super.notes,
    super.attachments,
    super.authorizationNumbers,
    super.client,
    super.lawyers,
    super.createdAt,
  });

  factory AuthorizationModel.fromJson(Map<String, dynamic> json) {
    return AuthorizationModel(
      id: json['id'] as int,
      companyName: json['company_name'] as String?,
      type: json['type'] as String?,
      authorizationNo: json['authorization_no'] as String?,
      endDate: json['end_date'] as String?,
      notes: json['notes'] as String?,
      attachments: List<String>.from(json['attachments'] ?? []),
      authorizationNumbers: List<Map<String, dynamic>>.from(
        json['authorization_numbers'] ?? [],
      ),
      client: json['client'] as Map<String, dynamic>?,
      lawyers: List<Map<String, dynamic>>.from(json['lawyers'] ?? []),
      createdAt: json['created_at'] as String?,
    );
  }
}
