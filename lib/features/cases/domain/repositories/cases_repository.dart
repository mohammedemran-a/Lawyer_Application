import '../entities/case.dart';

abstract class CasesRepository {
  Future<List<Case>> getCases({
    String? status,
    String? category,
    String? search,
    int page = 1,
  });

  Future<Case> getCaseById(int id);
}
