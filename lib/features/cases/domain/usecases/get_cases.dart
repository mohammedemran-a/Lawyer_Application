import '../entities/case.dart';
import '../repositories/cases_repository.dart';

class GetCasesUseCase {
  final CasesRepository _repository;
  const GetCasesUseCase(this._repository);

  Future<List<Case>> call({
    String? status,
    String? category,
    String? search,
    int page = 1,
  }) {
    return _repository.getCases(
      status: status,
      category: category,
      search: search,
      page: page,
    );
  }
}

class GetCaseByIdUseCase {
  final CasesRepository _repository;
  const GetCaseByIdUseCase(this._repository);

  Future<Case> call(int id) => _repository.getCaseById(id);
}
