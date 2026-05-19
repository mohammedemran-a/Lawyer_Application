import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../state/hearings_provider.dart';
import '../widgets/hearing_card.dart';
import 'hearing_detail_screen.dart';

class HearingsScreen extends ConsumerWidget {
  const HearingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hearingsAsync = ref.watch(hearingsProvider);
    final filter = ref.watch(hearingsFilterProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('الجلسات'),
        backgroundColor: const Color(0xFFD4A24C),
        foregroundColor: Colors.white,
        actions: [
          Row(
            children: [
              const Text(
                'القادمة فقط',
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
              Switch(
                value: filter.upcomingOnly,
                onChanged:
                    (v) => ref
                        .read(hearingsFilterProvider.notifier)
                        .update((f) => f.copyWith(upcomingOnly: v)),
                activeColor: Colors.white,
              ),
            ],
          ),
        ],
      ),
      body: hearingsAsync.when(
        loading: () => const LoadingWidget(),
        error:
            (e, _) => AppErrorWidget(
              message: 'حدث خطأ أثناء تحميل الجلسات',
              onRetry: () => ref.invalidate(hearingsProvider),
            ),
        data:
            (hearings) =>
                hearings.isEmpty
                    ? const Center(child: Text('لا توجد جلسات'))
                    : RefreshIndicator(
                      onRefresh: () async => ref.invalidate(hearingsProvider),
                      child: ListView.builder(
                        itemCount: hearings.length,
                        itemBuilder:
                            (_, i) => HearingCard(
                              hearing: hearings[i],
                              onTap:
                                  () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder:
                                          (_) => HearingDetailScreen(
                                            hearingId: hearings[i].id,
                                          ),
                                    ),
                                  ),
                            ),
                      ),
                    ),
      ),
    );
  }
}
