import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../auth/presentation/state/auth_provider.dart';
import '../../../cases/presentation/screens/cases_screen.dart';
import '../../../hearings/presentation/screens/hearings_screen.dart';
import '../../../bot/presentation/screens/bot_screen.dart';
import '../../../tasks/presentation/screens/tasks_screen.dart';
import '../../../documents/presentation/screens/documents_screen.dart';
import '../../../authorizations/presentation/screens/authorizations_screen.dart';
import '../../../contracts/presentation/screens/contracts_screen.dart';
import '../../../consultations/presentation/screens/consultations_screen.dart';
import '../../../profile/presentation/screens/profile_screen.dart';
import '../../../notifications/presentation/state/notifications_provider.dart';
import '../state/home_provider.dart';
import '../../../navigation/app_router.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _currentIndex = 0;

  static const _orange = Color(0xFFD4A24C);

  @override
  Widget build(BuildContext context) {
    final userType = ref.watch(userTypeProvider);
    final isLawyer = userType == 'lawyer';

    // ─── الشاشات ─────────────────────────────────────────────────
    final screens = [
      _HomeDashboard(isLawyer: isLawyer),
      const CasesScreen(),
      const BotScreen(),
      const ProfileScreen(),
    ];

    // ─── تبويبات الشريط ──────────────────────────────────────────
    final navItems = [
      const BottomNavigationBarItem(
        icon: Icon(Icons.home_outlined),
        label: 'الرئيسية',
      ),
      const BottomNavigationBarItem(
        icon: Icon(Icons.balance_outlined),
        label: 'القضايا',
      ),
      const BottomNavigationBarItem(
        icon: Icon(Icons.smart_toy_outlined),
        label: 'البوت',
      ),
      const BottomNavigationBarItem(
        icon: Icon(Icons.person_outline),
        label: 'حسابي',
      ),
    ];

    final safeIndex = _currentIndex.clamp(0, screens.length - 1);

    return Scaffold(
      body: screens[safeIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: safeIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        selectedItemColor: _orange,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: navItems,
      ),
    );
  }
}

// ─── Dashboard ────────────────────────────────────────────────────────────────

class _HomeDashboard extends ConsumerStatefulWidget {
  final bool isLawyer;
  const _HomeDashboard({required this.isLawyer});

  @override
  ConsumerState<_HomeDashboard> createState() => _HomeDashboardState();
}

class _HomeDashboardState extends ConsumerState<_HomeDashboard> {
  static const _orange = Color(0xFFD4A24C);

  // ─── بيانات البطاقات الثابتة (placeholder) ───────────────────
  static const _sliderCards = [
    _SliderCardData(
      icon: Icons.gavel_outlined,
      title: 'آخر الأخبار القانونية',
      subtitle: 'ابقَ على اطلاع بأحدث التشريعات والأنظمة القانونية.',
    ),
    _SliderCardData(
      icon: Icons.balance_outlined,
      title: 'القضايا النشطة',
      subtitle: 'تابع قضاياك الجارية وآخر مستجداتها بسهولة.',
    ),
    _SliderCardData(
      icon: Icons.notifications_outlined,
      title: 'التنبيهات والمواعيد',
      subtitle: 'لا تفوّت أي جلسة أو موعد مهم قادم.',
    ),
  ];

  late final PageController _pageController;
  int _currentPage = 0;
  Timer? _autoScrollTimer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.88);
    _startAutoScroll();

    // تحميل الإشعارات عند فتح الصفحة
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(notificationsProvider.notifier).loadNotifications();
    });
  }

  void _startAutoScroll() {
    _autoScrollTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted) return;
      final next = (_currentPage + 1) % _sliderCards.length;
      _pageController.animateToPage(
        next,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final userName = authState is AuthAuthenticated ? authState.user.name : '';
    final notificationsState = ref.watch(notificationsProvider);
    final unreadCount = notificationsState.unreadCount;

    return Scaffold(
      appBar: AppBar(
        title: const Text('مكتب المحاماة'),
        backgroundColor: _orange,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: 'الإشعارات',
            icon: Badge(
              label: Text(unreadCount > 99 ? '99+' : unreadCount.toString()),
              isLabelVisible: unreadCount > 0,
              backgroundColor: Colors.red,
              child: const Icon(Icons.notifications_outlined),
            ),
            onPressed: () => context.push(AppRoutes.notifications),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ─── ترحيب ───────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              'مرحباً $userName',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onSurface,
              ),
              textAlign: TextAlign.start,
            ),
          ),
          const SizedBox(height: 16),

          // ─── Slider ──────────────────────────────────────────
          SizedBox(
            height: 180,
            child: PageView.builder(
              controller: _pageController,
              itemCount: _sliderCards.length,
              onPageChanged: (i) => setState(() => _currentPage = i),
              itemBuilder: (context, index) {
                return _SliderCard(data: _sliderCards[index]);
              },
            ),
          ),
          const SizedBox(height: 12),

          // ─── Page Indicators ─────────────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_sliderCards.length, (i) {
              final isActive = i == _currentPage;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: isActive ? 24 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: isActive ? _orange : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(4),
                ),
              );
            }),
          ),
          const SizedBox(height: 24),

          // ─── عنوان الوصول السريع ─────────────────────────────
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              'الوصول السريع',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
          const SizedBox(height: 12),

          // ─── بطاقتا التوكيلات والمستندات جنباً لجنب ──────────
          Row(
            children: [
              Expanded(
                child: _GridAccessCard(
                  icon: Icons.assignment_ind_outlined,
                  label: 'التوكيلات',
                  onTap:
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AuthorizationsScreen(),
                        ),
                      ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _GridAccessCard(
                  icon: Icons.description_outlined,
                  label: 'المستندات',
                  onTap:
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const DocumentsScreen(),
                        ),
                      ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _GridAccessCard(
                  icon: Icons.gavel_outlined,
                  label: 'الجلسات',
                  onTap:
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const HearingsScreen(),
                        ),
                      ),
                ),
              ),
              if (widget.isLawyer) ...[
                const SizedBox(width: 12),
                Expanded(
                  child: _GridAccessCard(
                    icon: Icons.task_outlined,
                    label: 'المهام',
                    onTap:
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const TasksScreen(),
                          ),
                        ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _GridAccessCard(
                  icon: Icons.request_quote_outlined,
                  label: 'العقود',
                  onTap:
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ContractsScreen(),
                        ),
                      ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _GridAccessCard(
                  icon: Icons.support_agent_outlined,
                  label: 'الاستشارات',
                  onTap:
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ConsultationsScreen(),
                        ),
                      ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // ─── بطاقة المكتبة القانونية (جديد) ───────────────────
          Row(
            children: [
              Expanded(
                child: _GridAccessCard(
                  icon: Icons.library_books_outlined,
                  label: 'المكتبة القانونية',
                  onTap: () => context.push(AppRoutes.laws),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _GridAccessCard(
                  icon: Icons.calendar_month_outlined,
                  label: 'التقويم القانوني',
                  onTap: () => context.push(AppRoutes.calendar),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── بيانات البطاقة الواحدة ───────────────────────────────────────────────────

class _SliderCardData {
  final IconData icon;
  final String title;
  final String subtitle;

  const _SliderCardData({
    required this.icon,
    required this.title,
    required this.subtitle,
  });
}

// ─── Widget البطاقة الواحدة ───────────────────────────────────────────────────

class _SliderCard extends StatelessWidget {
  final _SliderCardData data;

  const _SliderCard({required this.data});

  static const _orange = Color(0xFFD4A24C);

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(20);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: _orange,
        borderRadius: borderRadius,
        boxShadow: [
          BoxShadow(
            color: _orange.withValues(alpha: 0.4),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            // ─── أيقونة خلفية شفافة ──────────────────────────────
            Positioned(
              top: 8,
              left: 8,
              child: Icon(
                data.icon,
                size: 60,
                color: Colors.white.withValues(alpha: 0.40),
              ),
            ),

            // ─── المحتوى ─────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    data.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    data.subtitle,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: 15,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.right,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Grid Access Card (تصميم الشبكة مع دائرة وأيقونة) ───────────────────────

class _GridAccessCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _GridAccessCard({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  static const _orange = Color(0xFFD4A24C);

  @override
  Widget build(BuildContext context) {
    final cardBg = Theme.of(context).cardColor;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _orange, width: 1.5),
      ),
      child: Material(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
        elevation: 3,
        shadowColor: Colors.black26,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ─── دائرة الأيقونة ───────────────────────────────
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: _orange.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: _orange, size: 30),
                ),
                const SizedBox(height: 14),
                // ─── النص ────────────────────────────────────────
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
