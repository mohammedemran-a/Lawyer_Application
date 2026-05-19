import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/core_providers.dart';
import '../../data/data_sources/laws_remote_data_source.dart';
import '../../data/repositories/laws_repository_impl.dart';
import '../../domain/entities/law.dart';
import '../../domain/repositories/laws_repository.dart';
import '../../domain/usecases/get_laws.dart';

// Data Sources
final lawsRemoteDataSourceProvider = Provider<LawsRemoteDataSource>((ref) {
  return LawsRemoteDataSourceImpl(ref.watch(apiClientProvider));
});

// Repositories
final lawsRepositoryProvider = Provider<LawsRepository>((ref) {
  return LawsRepositoryImpl(ref.watch(lawsRemoteDataSourceProvider));
});

// Use Cases
final getLawsProvider = Provider<GetLaws>((ref) {
  return GetLaws(ref.watch(lawsRepositoryProvider));
});

// State Model
class LawsState {
  final List<Law> laws;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasMore;
  final int currentPage;
  final String? error;

  LawsState({
    required this.laws,
    required this.isLoading,
    required this.isLoadingMore,
    required this.hasMore,
    required this.currentPage,
    this.error,
  });

  LawsState copyWith({
    List<Law>? laws,
    bool? isLoading,
    bool? isLoadingMore,
    bool? hasMore,
    int? currentPage,
    String? error,
  }) {
    return LawsState(
      laws: laws ?? this.laws,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
      currentPage: currentPage ?? this.currentPage,
      error: error ?? this.error,
    );
  }

  factory LawsState.initial() => LawsState(
    laws: [],
    isLoading: false,
    isLoadingMore: false,
    hasMore: true,
    currentPage: 1,
  );
}

// State Notifier
class LawsNotifier extends StateNotifier<LawsState> {
  final GetLaws _getLaws;
  final String? search;
  final String? category;

  LawsNotifier(this._getLaws, {this.search, this.category})
    : super(LawsState.initial()) {
    loadLaws();
  }

  Future<void> loadLaws() async {
    if (state.isLoading) return;

    state = state.copyWith(isLoading: true, error: null);

    try {
      final results = await _getLaws.call(
        search: search,
        category: category,
        page: 1,
      );

      state = state.copyWith(
        laws: results,
        isLoading: false,
        currentPage: 1,
        hasMore: results.length >= 15, // الافتراضي في Laravel هو 15
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) return;

    state = state.copyWith(isLoadingMore: true);

    try {
      final nextPage = state.currentPage + 1;
      final results = await _getLaws.call(
        search: search,
        category: category,
        page: nextPage,
      );

      if (results.isEmpty) {
        state = state.copyWith(isLoadingMore: false, hasMore: false);
      } else {
        state = state.copyWith(
          laws: [...state.laws, ...results],
          isLoadingMore: false,
          currentPage: nextPage,
          hasMore: results.length >= 15,
        );
      }
    } catch (e) {
      state = state.copyWith(isLoadingMore: false);
    }
  }
}

// Providers
final lawsSearchQueryProvider = StateProvider<String>((ref) => '');
final lawsCategoryProvider = StateProvider<String?>((ref) => null);

final lawsStateProvider =
    StateNotifierProvider.autoDispose<LawsNotifier, LawsState>((ref) {
      final search = ref.watch(lawsSearchQueryProvider);
      final category = ref.watch(lawsCategoryProvider);
      final getLaws = ref.watch(getLawsProvider);

      return LawsNotifier(getLaws, search: search, category: category);
    });
