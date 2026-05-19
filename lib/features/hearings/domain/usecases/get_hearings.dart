import '../entities/hearing.dart';
import '../repositories/hearings_repository.dart';

class GetHearingsUseCase {
  final HearingsRepository _repository;
  const GetHearingsUseCase(this._repository);

  Future<List<Hearing>> call({
    int? caseId,
    String? from,
    String? until,
    bool upcomingOnly = false,
    int page = 1,
  }) {
    return _repository.getHearings(
      caseId: caseId,
      from: from,
      until: until,
      upcomingOnly: upcomingOnly,
      page: page,
    );
  }
}

class GetHearingByIdUseCase {
  final HearingsRepository _repository;
  const GetHearingByIdUseCase(this._repository);

  Future<Hearing> call(int id) => _repository.getHearingById(id);
}
