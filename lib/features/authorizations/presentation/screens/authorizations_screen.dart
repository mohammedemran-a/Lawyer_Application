import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../state/authorizations_provider.dart';
import '../widgets/authorization_card.dart';
import 'authorization_detail_screen.dart';

class AuthorizationsScreen extends ConsumerStatefulWidget {
  const AuthorizationsScreen({super.key});

  @override
  ConsumerState<AuthorizationsScreen> createState() =>
      _AuthorizationsScreenState();
}

class _AuthorizationsScreenState extends ConsumerState<AuthorizationsScreen> {
  final _searchController = TextEditingController();

  static const _types = ['الكل', 'خاص', 'عام'];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authorizationsAsync = ref.watch(authorizationsProvider);
    final filter = ref.watch(authorizationsFilterProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('التوكيلات'),
        backgroundColor: const Color(0xFFD4A24C),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildTypeFilter(filter.type),
          Expanded(
            child: authorizationsAsync.when(
              loading: () => const LoadingWidget(),
              error:
                  (e, _) => AppErrorWidget(
                    message: 'حدث خطأ أثناء تحميل التوكيلات',
                    onRetry: () => ref.invalidate(authorizationsProvider),
                  ),
              data:
                  (list) =>
                      list.isEmpty
                          ? const Center(child: Text('لا توجد توكيلات'))
                          : RefreshIndicator(
                            onRefresh:
                                () async =>
                                    ref.invalidate(authorizationsProvider),
                            child: ListView.builder(
                              itemCount: list.length,
                              itemBuilder:
                                  (_, i) => AuthorizationCard(
                                    authorization: list[i],
                                    onTap:
                                        () => Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder:
                                                (_) => AuthorizationDetailScreen(
                                                  id: list[i].id,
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
            hintText: 'بحث برقم التوكيل أو اسم الشركة',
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
                            .read(authorizationsFilterProvider.notifier)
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
                  .read(authorizationsFilterProvider.notifier)
                  .update((f) => f.copyWith(search: v.isEmpty ? null : v)),
        ),
      ),
    );
  }

  Widget _buildTypeFilter(String? selectedType) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      height: 50,
      margin: const EdgeInsets.only(bottom: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: _types.length,
        itemBuilder: (_, i) {
          final t = _types[i];
          final selected = (selectedType ?? 'الكل') == t;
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
                        .read(authorizationsFilterProvider.notifier)
                        .update(
                          (f) => AuthorizationsFilter(
                            type: t == 'الكل' ? null : t,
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
                      t,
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
