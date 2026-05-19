import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../state/cases_provider.dart';
import '../widgets/case_card.dart';
import 'case_detail_screen.dart';

class CasesScreen extends ConsumerStatefulWidget {
  const CasesScreen({super.key});

  @override
  ConsumerState<CasesScreen> createState() => _CasesScreenState();
}

class _CasesScreenState extends ConsumerState<CasesScreen> {
  final _searchController = TextEditingController();

  static const _statuses = [
    'الكل',
    'قيد النظر',
    'منتهية بحكم',
    'منتهية بصلح',
    'منتهية بتنازل',
    'معلقة',
    'مؤجلة',
    'متوقفة',
    'مغلقة',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final casesAsync = ref.watch(casesProvider);
    final filter = ref.watch(casesFilterProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('القضايا'),
        backgroundColor: const Color(0xFFD4A24C),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildStatusFilter(filter.status),
          Expanded(
            child: casesAsync.when(
              loading: () => const LoadingWidget(),
              error:
                  (e, _) => AppErrorWidget(
                    message: 'حدث خطأ أثناء تحميل القضايا',
                    onRetry: () => ref.invalidate(casesProvider),
                  ),
              data:
                  (cases) =>
                      cases.isEmpty
                          ? const Center(child: Text('لا توجد قضايا'))
                          : RefreshIndicator(
                            onRefresh:
                                () async => ref.invalidate(casesProvider),
                            child: ListView.builder(
                              itemCount: cases.length,
                              itemBuilder:
                                  (_, i) => CaseCard(
                                    caseModel: cases[i],
                                    onTap:
                                        () => Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder:
                                                (_) => CaseDetailScreen(
                                                  caseId: cases[i].id,
                                                ),
                                          ),
                                        ),
                                  ),
                            ),
                          ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? Colors.grey[850] : Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: TextField(
          controller: _searchController,
          style: TextStyle(color: isDark ? Colors.white : Colors.black87),
          decoration: InputDecoration(
            hintText: 'بحث برقم أو موضوع القضية',
            hintStyle: TextStyle(
              color: isDark ? Colors.white38 : Colors.black38,
              fontSize: 14,
            ),
            prefixIcon: Icon(
              Icons.search,
              color: isDark ? Colors.white38 : Colors.black38,
            ),
            suffixIcon:
                _searchController.text.isNotEmpty
                    ? IconButton(
                      icon: Icon(
                        Icons.clear,
                        color: isDark ? Colors.white38 : Colors.black38,
                      ),
                      onPressed: () {
                        _searchController.clear();
                        ref
                            .read(casesFilterProvider.notifier)
                            .update((f) => f.copyWith(search: null));
                        setState(() {});
                      },
                    )
                    : null,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: 16,
            ),
          ),
          onChanged: (v) {
            setState(() {});
          },
          onSubmitted:
              (v) => ref
                  .read(casesFilterProvider.notifier)
                  .update((f) => f.copyWith(search: v.isEmpty ? null : v)),
        ),
      ),
    );
  }

  Widget _buildStatusFilter(String? selectedStatus) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      height: 50,
      margin: const EdgeInsets.only(bottom: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: _statuses.length,
        itemBuilder: (_, i) {
          final s = _statuses[i];
          final selected = (selectedStatus ?? 'الكل') == s;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            child: Material(
              elevation: 2,
              shadowColor: Colors.black.withValues(alpha: isDark ? 0.4 : 0.2),
              borderRadius: BorderRadius.circular(25),
              color:
                  selected
                      ? const Color(0xFFD4A24C)
                      : (isDark ? Colors.grey[850] : Colors.white),
              child: InkWell(
                borderRadius: BorderRadius.circular(25),
                onTap:
                    () => ref
                        .read(casesFilterProvider.notifier)
                        .update(
                          (f) => CasesFilter(
                            status: s == 'الكل' ? null : s,
                            search: f.search,
                          ),
                        ),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  child: Center(
                    child: Text(
                      s,
                      style: TextStyle(
                        color:
                            selected
                                ? Colors.white
                                : (isDark ? Colors.white70 : Colors.black54),
                        fontSize: 14,
                        fontWeight:
                            selected ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
