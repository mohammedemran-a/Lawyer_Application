import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../navigation/app_router.dart';
import '../state/laws_provider.dart';
import '../widgets/law_card.dart';
import 'package:go_router/go_router.dart';

class LawsLibraryScreen extends ConsumerStatefulWidget {
  const LawsLibraryScreen({super.key});

  @override
  ConsumerState<LawsLibraryScreen> createState() => _LawsLibraryScreenState();
}

class _LawsLibraryScreenState extends ConsumerState<LawsLibraryScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref.read(lawsStateProvider.notifier).loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final lawsState = ref.watch(lawsStateProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('المكتبة القانونية'),
        backgroundColor: const Color(0xFFD4A24C),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // ─── Search Bar ──────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'بحث في القوانين...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              onChanged: (value) {
                ref.read(lawsSearchQueryProvider.notifier).state = value;
              },
            ),
          ),

          // ─── Laws List ───────────────────────────────────────────
          Expanded(child: _buildContent(lawsState)),
        ],
      ),
    );
  }

  Widget _buildContent(LawsState state) {
    if (state.isLoading && state.laws.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.error != null && state.laws.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, color: Colors.red, size: 40),
              const SizedBox(height: 10),
              Text(state.error!, textAlign: TextAlign.center),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed:
                    () => ref.read(lawsStateProvider.notifier).loadLaws(),
                child: const Text('إعادة المحاولة'),
              ),
            ],
          ),
        ),
      );
    }

    if (state.laws.isEmpty) {
      return const Center(child: Text('لا توجد قوانين متاحة حالياً'));
    }

    return ListView.builder(
      controller: _scrollController,
      itemCount: state.laws.length + (state.hasMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == state.laws.length) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final law = state.laws[index];
        return LawCard(
          law: law,
          onTap: () {
            context.push(AppRoutes.lawDetail, extra: law);
          },
        );
      },
    );
  }
}
