import '../entities/law.dart';

abstract class LawsRepository {
  Future<List<Law>> getLaws({
    String? category,
    String? search,
    int page = 1,
  });

  Future<Law> getLawById(int id);
}
