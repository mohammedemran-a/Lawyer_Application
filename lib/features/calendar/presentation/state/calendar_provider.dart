import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/core_providers.dart';
import '../../data/data_sources/calendar_remote_data_source.dart';
import '../../data/repositories/calendar_repository_impl.dart';
import '../../domain/entities/calendar_event.dart';
import '../../domain/repositories/calendar_repository.dart';

final calendarRemoteDataSourceProvider = Provider<CalendarRemoteDataSource>((
  ref,
) {
  return CalendarRemoteDataSourceImpl(ref.watch(apiClientProvider));
});

final calendarRepositoryProvider = Provider<CalendarRepository>((ref) {
  return CalendarRepositoryImpl(ref.watch(calendarRemoteDataSourceProvider));
});

class CalendarState {
  final List<CalendarEvent> events;
  final bool isLoading;
  final String? error;
  final DateTime focusedDay;
  final DateTime? selectedDay;

  CalendarState({
    required this.events,
    required this.isLoading,
    this.error,
    required this.focusedDay,
    this.selectedDay,
  });

  CalendarState copyWith({
    List<CalendarEvent>? events,
    bool? isLoading,
    String? error,
    DateTime? focusedDay,
    DateTime? selectedDay,
  }) {
    return CalendarState(
      events: events ?? this.events,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      focusedDay: focusedDay ?? this.focusedDay,
      selectedDay: selectedDay ?? this.selectedDay,
    );
  }

  factory CalendarState.initial() => CalendarState(
    events: [],
    isLoading: false,
    focusedDay: DateTime.now(),
    selectedDay: DateTime.now(),
  );
}

class CalendarNotifier extends StateNotifier<CalendarState> {
  final CalendarRepository _repository;

  CalendarNotifier(this._repository) : super(CalendarState.initial()) {
    loadEvents(state.focusedDay);
  }

  Future<void> loadEvents(DateTime month) async {
    if (!mounted) return;
    state = state.copyWith(isLoading: true, error: null);

    try {
      final startDate = DateTime(month.year, month.month, 1);
      final endDate = DateTime(month.year, month.month + 1, 0);

      final events = await _repository.getEvents(
        startDate: startDate,
        endDate: endDate,
      );

      if (!mounted) return;
      state = state.copyWith(events: events, isLoading: false);
    } catch (e) {
      if (!mounted) return;
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    state = state.copyWith(selectedDay: selectedDay, focusedDay: focusedDay);
  }

  void onPageChanged(DateTime focusedDay) {
    state = state.copyWith(focusedDay: focusedDay);
    loadEvents(focusedDay);
  }
}

final calendarProvider =
    StateNotifierProvider.autoDispose<CalendarNotifier, CalendarState>((ref) {
      return CalendarNotifier(ref.watch(calendarRepositoryProvider));
    });
