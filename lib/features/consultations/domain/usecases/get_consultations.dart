import '../entities/consultation.dart';
import '../repositories/consultations_repository.dart';

class GetConsultationsUseCase {
  final ConsultationsRepository _repository;
  const GetConsultationsUseCase(this._repository);

  Future<List<Consultation>> call({
    String? status,
    String? type,
    String? stage,
    String? search,
    int page = 1,
  }) {
    return _repository.getConsultations(
      status: status,
      type: type,
      stage: stage,
      search: search,
      page: page,
    );
  }
}

class GetConsultationByIdUseCase {
  final ConsultationsRepository _repository;
  const GetConsultationByIdUseCase(this._repository);

  Future<Consultation> call(int id) => _repository.getConsultationById(id);
}
