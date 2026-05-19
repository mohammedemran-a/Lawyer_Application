import '../../domain/entities/law.dart';
import '../../domain/repositories/laws_repository.dart';

class GetLaws {
  final LawsRepository repository;
  GetLaws(this.repository);

  Future<List<Law>> call({
    String? category,
    String? search,
    int page = 1,
  }) {
    return repository.getLaws(
      category: category,
      search: search,
      page: page,
    );
  }
}
