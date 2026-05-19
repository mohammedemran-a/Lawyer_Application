import '../entities/consultation.dart';

abstract class ConsultationsRepository {
  Future<List<Consultation>> getConsultations({
    String? status,
    String? type,
    String? stage,
    String? search,
    int page = 1,
  });

  Future<Consultation> getConsultationById(int id);
}
