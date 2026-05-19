import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/core_providers.dart';
import '../../data/data_sources/contracts_remote_data_source.dart';
import '../../data/repositories/contracts_repository_impl.dart';
import '../../domain/entities/contract.dart';
import '../../domain/repositories/contracts_repository.dart';
import '../../domain/usecases/get_contracts.dart';

final contractsRemoteDataSourceProvider = Provider<ContractsRemoteDataSource>((
  ref,
) {
  return ContractsRemoteDataSource(ref.watch(apiClientProvider));
});

final contractsRepositoryProvider = Provider<ContractsRepository>((ref) {
  return ContractsRepositoryImpl(ref.watch(contractsRemoteDataSourceProvider));
});

final getContractsUseCaseProvider = Provider<GetContractsUseCase>((ref) {
  return GetContractsUseCase(ref.watch(contractsRepositoryProvider));
});

final getContractByIdUseCaseProvider = Provider<GetContractByIdUseCase>((ref) {
  return GetContractByIdUseCase(ref.watch(contractsRepositoryProvider));
});

class ContractsFilter {
  final String? status;
  final String? contractType;
  final String? search;
  final bool expiringSoon;

  const ContractsFilter({
    this.status,
    this.contractType,
    this.search,
    this.expiringSoon = false,
  });

  ContractsFilter copyWith({
    String? status,
    String? contractType,
    String? search,
    bool? expiringSoon,
  }) {
    return ContractsFilter(
      status: status ?? this.status,
      contractType: contractType ?? this.contractType,
      search: search ?? this.search,
      expiringSoon: expiringSoon ?? this.expiringSoon,
    );
  }
}

final contractsFilterProvider = StateProvider<ContractsFilter>(
  (ref) => const ContractsFilter(),
);

final contractsProvider = FutureProvider.autoDispose<List<Contract>>((ref) {
  final filter = ref.watch(contractsFilterProvider);
  final useCase = ref.watch(getContractsUseCaseProvider);
  return useCase(
    status: filter.status,
    contractType: filter.contractType,
    search: filter.search,
    expiringSoon: filter.expiringSoon,
  );
});

final contractDetailProvider = FutureProvider.autoDispose.family<Contract, int>(
  (ref, id) {
    return ref.watch(getContractByIdUseCaseProvider).call(id);
  },
);
