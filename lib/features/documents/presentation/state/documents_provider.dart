import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/core_providers.dart';
import '../../data/data_sources/documents_remote_data_source.dart';
import '../../data/repositories/documents_repository_impl.dart';
import '../../domain/entities/document.dart';
import '../../domain/repositories/documents_repository.dart';
import '../../domain/usecases/get_documents.dart';

// ─── Providers للطبقات ───────────────────────────────────────────────────────

final documentsRemoteDataSourceProvider = Provider<DocumentsRemoteDataSource>((
  ref,
) {
  return DocumentsRemoteDataSource(ref.watch(apiClientProvider));
});

final documentsRepositoryProvider = Provider<DocumentsRepository>((ref) {
  return DocumentsRepositoryImpl(ref.watch(documentsRemoteDataSourceProvider));
});

final getDocumentsUseCaseProvider = Provider<GetDocumentsUseCase>((ref) {
  return GetDocumentsUseCase(ref.watch(documentsRepositoryProvider));
});

final getDocumentByIdUseCaseProvider = Provider<GetDocumentByIdUseCase>((ref) {
  return GetDocumentByIdUseCase(ref.watch(documentsRepositoryProvider));
});

// ─── Filter State ─────────────────────────────────────────────────────────────

class DocumentsFilter {
  final String? docType;
  final String? search;

  const DocumentsFilter({this.docType, this.search});

  DocumentsFilter copyWith({String? docType, String? search}) {
    return DocumentsFilter(
      docType: docType ?? this.docType,
      search: search ?? this.search,
    );
  }
}

final documentsFilterProvider = StateProvider<DocumentsFilter>(
  (ref) => const DocumentsFilter(),
);

// ─── List Provider ────────────────────────────────────────────────────────────

final documentsProvider = FutureProvider.autoDispose<List<Document>>((ref) {
  final filter = ref.watch(documentsFilterProvider);
  final useCase = ref.watch(getDocumentsUseCaseProvider);
  return useCase(docType: filter.docType, search: filter.search);
});

// ─── Detail Provider ──────────────────────────────────────────────────────────

final documentDetailProvider = FutureProvider.autoDispose.family<Document, int>(
  (ref, id) {
    return ref.watch(getDocumentByIdUseCaseProvider).call(id);
  },
);
