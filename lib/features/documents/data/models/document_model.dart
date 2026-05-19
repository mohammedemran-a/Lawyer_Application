import '../../domain/entities/document.dart';

class DocumentModel extends Document {
  const DocumentModel({
    required super.id,
    required super.name,
    super.docType,
    super.notes,
    super.isMissing,
    super.uploadAt,
    super.createdAt,
    super.files,
    super.filesCount,
    super.legalCase,
    super.client,
    super.lawyer,
  });

  factory DocumentModel.fromJson(Map<String, dynamic> json) {
    return DocumentModel(
      id: json['id'] as int,
      name: json['name'] as String,
      docType: json['doc_type'] as String?,
      notes: json['notes'] as String?,
      isMissing: json['is_missing'] as bool? ?? false,
      uploadAt: json['upload_at'] as String?,
      createdAt: json['created_at'] as String?,
      files: List<String>.from(json['files'] ?? []),
      filesCount: json['files_count'] as int? ?? 0,
      legalCase: json['case'] as Map<String, dynamic>?,
      client: json['client'] as Map<String, dynamic>?,
      lawyer: json['lawyer'] as Map<String, dynamic>?,
    );
  }
}
