import '../../domain/entities/law.dart';

class LawModel extends Law {
  LawModel({
    required super.id,
    super.lawNumber,
    required super.lawTitle,
    super.lawDescription,
    super.issueDate,
    super.amendmentDate,
    super.lawCategory,
    super.attachmentUrl,
  });

  factory LawModel.fromJson(Map<String, dynamic> json) {
    return LawModel(
      id: json['id'],
      lawNumber: json['law_number'],
      lawTitle: json['law_title'] ?? '',
      lawDescription: json['law_description'],
      issueDate: json['issue_date'],
      amendmentDate: json['amendment_date'],
      lawCategory: json['law_category'],
      attachmentUrl: json['attachment_url'],
    );
  }
}
