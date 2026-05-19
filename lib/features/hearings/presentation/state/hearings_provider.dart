import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/core_providers.dart';
import '../../data/data_sources/hearings_remote_data_source.dart';
import '../../data/repositories/hearings_repository_impl.dart';
import '../../domain/entities/hearing.dart';
import '../../domain/repositories/hearings_repository.dart';
import '../../domain/usecases/get_hearings.dart';

// ─── Providers للطبقات ───────────────────────────────────────────────────────

final hearingsRemoteDataSourceProvider = Provider<HearingsRemoteDataSource>((
  ref,
) {
  return HearingsRemoteDataSource(ref.watch(apiClientProvider));
});

final hearingsRepositoryProvider = Provider<HearingsRepository>((ref) {
  return HearingsRepositoryImpl(ref.watch(hearingsRemoteDataSourceProvider));
});

final getHearingsUseCaseProvider = Provider<GetHearingsUseCase>((ref) {
  return GetHearingsUseCase(ref.watch(hearingsRepositoryProvider));
});

final getHearingByIdUseCaseProvider = Provider<GetHearingByIdUseCase>((ref) {
  return GetHearingByIdUseCase(ref.watch(hearingsRepositoryProvider));
});

// ─── Hearings Filter State ────────────────────────────────────────────────────

class HearingsFilter {
  final bool upcomingOnly;
  final int? caseId;

  const HearingsFilter({this.upcomingOnly = false, this.caseId});

  HearingsFilter copyWith({bool? upcomingOnly, int? caseId}) {
    return HearingsFilter(
      upcomingOnly: upcomingOnly ?? this.upcomingOnly,
      caseId: caseId ?? this.caseId,
    );
  }
}

final hearingsFilterProvider = StateProvider<HearingsFilter>(
  (ref) => const HearingsFilter(),
);

// ─── Hearings List Provider ───────────────────────────────────────────────────

final hearingsProvider = FutureProvider.autoDispose<List<Hearing>>((ref) {
  final filter = ref.watch(hearingsFilterProvider);
  final useCase = ref.watch(getHearingsUseCaseProvider);
  return useCase(upcomingOnly: filter.upcomingOnly, caseId: filter.caseId);
});

// ─── Hearing Detail Provider ──────────────────────────────────────────────────

final hearingDetailProvider = FutureProvider.autoDispose.family<Hearing, int>((
  ref,
  id,
) {
  final useCase = ref.watch(getHearingByIdUseCaseProvider);
  return useCase(id);
});
