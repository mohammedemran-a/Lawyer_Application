import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/core_providers.dart';
import '../../data/data_sources/consultations_remote_data_source.dart';
import '../../data/repositories/consultations_repository_impl.dart';
import '../../domain/entities/consultation.dart';
import '../../domain/repositories/consultations_repository.dart';
import '../../domain/usecases/get_consultations.dart';

final consultationsRemoteDataSourceProvider =
    Provider<ConsultationsRemoteDataSource>((ref) {
      return ConsultationsRemoteDataSource(ref.watch(apiClientProvider));
    });

final consultationsRepositoryProvider = Provider<ConsultationsRepository>((
  ref,
) {
  return ConsultationsRepositoryImpl(
    ref.watch(consultationsRemoteDataSourceProvider),
  );
});

final getConsultationsUseCaseProvider = Provider<GetConsultationsUseCase>((
  ref,
) {
  return GetConsultationsUseCase(ref.watch(consultationsRepositoryProvider));
});

final getConsultationByIdUseCaseProvider =
    Provider<GetConsultationByIdUseCase>((ref) {
      return GetConsultationByIdUseCase(
        ref.watch(consultationsRepositoryProvider),
      );
    });

class ConsultationsFilter {
  final String? status;
  final String? type;
  final String? stage;
  final String? search;

  const ConsultationsFilter({
    this.status,
    this.type,
    this.stage,
    this.search,
  });
}

final consultationsFilterProvider = StateProvider<ConsultationsFilter>(
  (ref) => const ConsultationsFilter(),
);

final consultationsProvider = FutureProvider.autoDispose<List<Consultation>>((
  ref,
) {
  final filter = ref.watch(consultationsFilterProvider);
  final useCase = ref.watch(getConsultationsUseCaseProvider);
  return useCase(
    status: filter.status,
    type: filter.type,
    stage: filter.stage,
    search: filter.search,
  );
});

final consultationDetailProvider = FutureProvider.autoDispose
    .family<Consultation, int>((ref, id) {
      return ref.watch(getConsultationByIdUseCaseProvider).call(id);
    });
