import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/core_providers.dart';
import '../../data/data_sources/cases_remote_data_source.dart';
import '../../data/repositories/cases_repository_impl.dart';
import '../../domain/entities/case.dart';
import '../../domain/repositories/cases_repository.dart';
import '../../domain/usecases/get_cases.dart';

// ─── Providers للطبقات ───────────────────────────────────────────────────────

final casesRemoteDataSourceProvider = Provider<CasesRemoteDataSource>((ref) {
  return CasesRemoteDataSource(ref.watch(apiClientProvider));
});

final casesRepositoryProvider = Provider<CasesRepository>((ref) {
  return CasesRepositoryImpl(ref.watch(casesRemoteDataSourceProvider));
});

final getCasesUseCaseProvider = Provider<GetCasesUseCase>((ref) {
  return GetCasesUseCase(ref.watch(casesRepositoryProvider));
});

final getCaseByIdUseCaseProvider = Provider<GetCaseByIdUseCase>((ref) {
  return GetCaseByIdUseCase(ref.watch(casesRepositoryProvider));
});

// ─── Cases Filter State ───────────────────────────────────────────────────────

class CasesFilter {
  final String? status;
  final String? search;

  const CasesFilter({this.status, this.search});

  CasesFilter copyWith({
    String? status,
    String? search,
    bool clearStatus = false,
    bool clearSearch = false,
  }) {
    return CasesFilter(
      status: clearStatus ? null : (status ?? this.status),
      search: clearSearch ? null : (search ?? this.search),
    );
  }
}

final casesFilterProvider = StateProvider<CasesFilter>(
  (ref) => const CasesFilter(),
);

// ─── Cases List Provider ──────────────────────────────────────────────────────

final casesProvider = FutureProvider.autoDispose<List<Case>>((ref) {
  final filter = ref.watch(casesFilterProvider);
  final useCase = ref.watch(getCasesUseCaseProvider);
  return useCase(status: filter.status, search: filter.search);
});

// ─── Case Detail Provider ─────────────────────────────────────────────────────

final caseDetailProvider = FutureProvider.autoDispose.family<Case, int>((
  ref,
  id,
) {
  final useCase = ref.watch(getCaseByIdUseCaseProvider);
  return useCase(id);
});
