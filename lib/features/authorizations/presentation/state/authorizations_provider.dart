import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/core_providers.dart';
import '../../data/data_sources/authorizations_remote_data_source.dart';
import '../../data/repositories/authorizations_repository_impl.dart';
import '../../domain/entities/authorization.dart';
import '../../domain/repositories/authorizations_repository.dart';
import '../../domain/usecases/get_authorizations.dart';

// ─── Providers للطبقات ───────────────────────────────────────────────────────

final authorizationsRemoteDataSourceProvider =
    Provider<AuthorizationsRemoteDataSource>((ref) {
      return AuthorizationsRemoteDataSource(ref.watch(apiClientProvider));
    });

final authorizationsRepositoryProvider = Provider<AuthorizationsRepository>((
  ref,
) {
  return AuthorizationsRepositoryImpl(
    ref.watch(authorizationsRemoteDataSourceProvider),
  );
});

final getAuthorizationsUseCaseProvider = Provider<GetAuthorizationsUseCase>((
  ref,
) {
  return GetAuthorizationsUseCase(ref.watch(authorizationsRepositoryProvider));
});

final getAuthorizationByIdUseCaseProvider =
    Provider<GetAuthorizationByIdUseCase>((ref) {
      return GetAuthorizationByIdUseCase(
        ref.watch(authorizationsRepositoryProvider),
      );
    });

// ─── Filter State ─────────────────────────────────────────────────────────────

class AuthorizationsFilter {
  final String? type;
  final String? search;

  const AuthorizationsFilter({this.type, this.search});

  AuthorizationsFilter copyWith({String? type, String? search}) {
    return AuthorizationsFilter(
      type: type ?? this.type,
      search: search ?? this.search,
    );
  }
}

final authorizationsFilterProvider = StateProvider<AuthorizationsFilter>(
  (ref) => const AuthorizationsFilter(),
);

// ─── List Provider ────────────────────────────────────────────────────────────

final authorizationsProvider = FutureProvider.autoDispose<List<Authorization>>((
  ref,
) {
  final filter = ref.watch(authorizationsFilterProvider);
  final useCase = ref.watch(getAuthorizationsUseCaseProvider);
  return useCase(type: filter.type, search: filter.search);
});

// ─── Detail Provider ──────────────────────────────────────────────────────────

final authorizationDetailProvider = FutureProvider.autoDispose
    .family<Authorization, int>((ref, id) {
      return ref.watch(getAuthorizationByIdUseCaseProvider).call(id);
    });
