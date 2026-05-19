import '../entities/contract.dart';
import '../repositories/contracts_repository.dart';

class GetContractsUseCase {
  final ContractsRepository _repository;
  const GetContractsUseCase(this._repository);

  Future<List<Contract>> call({
    String? status,
    String? contractType,
    String? search,
    bool expiringSoon = false,
    int page = 1,
  }) {
    return _repository.getContracts(
      status: status,
      contractType: contractType,
      search: search,
      expiringSoon: expiringSoon,
      page: page,
    );
  }
}

class GetContractByIdUseCase {
  final ContractsRepository _repository;
  const GetContractByIdUseCase(this._repository);

  Future<Contract> call(int id) => _repository.getContractById(id);
}
