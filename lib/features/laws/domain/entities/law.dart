class Law {
  final int id;
  final String? lawNumber;
  final String lawTitle;
  final String? lawDescription;
  final String? issueDate;
  final String? amendmentDate;
  final String? lawCategory;
  final String? attachmentUrl;

  Law({
    required this.id,
    this.lawNumber,
    required this.lawTitle,
    this.lawDescription,
    this.issueDate,
    this.amendmentDate,
    this.lawCategory,
    this.attachmentUrl,
  });
}
