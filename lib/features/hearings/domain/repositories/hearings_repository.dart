import '../entities/hearing.dart';

abstract class HearingsRepository {
  Future<List<Hearing>> getHearings({
    int? caseId,
    String? from,
    String? until,
    bool upcomingOnly = false,
    int page = 1,
  });

  Future<Hearing> getHearingById(int id);
}
