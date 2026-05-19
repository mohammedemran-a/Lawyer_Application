import '../entities/contract.dart';

abstract class ContractsRepository {
  Future<List<Contract>> getContracts({
    String? status,
    String? contractType,
    String? search,
    bool expiringSoon = false,
    int page = 1,
  });

  Future<Contract> getContractById(int id);
}
