class Document {
  final int id;
  final String name;
  final String? docType;
  final String? notes;
  final bool isMissing;
  final String? uploadAt;
  final String? createdAt;
  final List<String> files;
  final int filesCount;
  final Map<String, dynamic>? legalCase;
  final Map<String, dynamic>? client;
  final Map<String, dynamic>? lawyer;

  const Document({
    required this.id,
    required this.name,
    this.docType,
    this.notes,
    this.isMissing = false,
    this.uploadAt,
    this.createdAt,
    this.files = const [],
    this.filesCount = 0,
    this.legalCase,
    this.client,
    this.lawyer,
  });
}
