import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../auth/presentation/state/auth_provider.dart';
import '../auth/presentation/screens/login_screen.dart';
import '../home/presentation/screens/home_screen.dart';
import '../auth/presentation/screens/splash_screen.dart';
import '../cases/presentation/screens/cases_screen.dart';
import '../cases/presentation/screens/case_detail_screen.dart';
import '../hearings/presentation/screens/hearings_screen.dart';
import '../hearings/presentation/screens/hearing_detail_screen.dart';
import '../bot/presentation/screens/bot_screen.dart';
import '../authorizations/presentation/screens/authorizations_screen.dart';
import '../authorizations/presentation/screens/authorization_detail_screen.dart';
import '../documents/presentation/screens/documents_screen.dart';
import '../documents/presentation/screens/document_detail_screen.dart';
import '../contracts/presentation/screens/contracts_screen.dart';
import '../contracts/presentation/screens/contract_detail_screen.dart';
import '../consultations/presentation/screens/consultations_screen.dart';
import '../consultations/presentation/screens/consultation_detail_screen.dart';
import '../profile/presentation/screens/profile_screen.dart';
import '../notifications/presentation/screens/notifications_screen.dart';
import '../laws/presentation/screens/laws_library_screen.dart';
import '../laws/presentation/screens/law_details_screen.dart';
import '../laws/domain/entities/law.dart';
import '../calendar/presentation/screens/calendar_screen.dart';

// ─── Route Names ──────────────────────────────────────────────────────────────

class AppRoutes {
  static const splash = '/';
  static const login = '/login';
  static const home = '/home';
  static const cases = '/cases';
  static const caseDetail = '/cases/:id';
  static const hearings = '/hearings';
  static const hearingDetail = '/hearings/:id';
  static const bot = '/bot';
  static const authorizations = '/authorizations';
  static const authorizationDetail = '/authorizations/:id';
  static const documents = '/documents';
  static const documentDetail = '/documents/:id';
  static const contracts = '/contracts';
  static const contractDetail = '/contracts/:id';
  static const consultations = '/consultations';
  static const consultationDetail = '/consultations/:id';
  static const profile = '/profile';
  static const notifications = '/notifications';
  static const laws = '/laws';
  static const lawDetail = '/laws/detail';
  static const calendar = '/calendar';
}

// ─── Router Provider ──────────────────────────────────────────────────────────

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: _AuthNotifierListenable(ref),
    redirect: (context, state) {
      final authState = ref.read(authProvider);
      final isSplashPage = state.matchedLocation == AppRoutes.splash;
      final isLoginPage = state.matchedLocation == AppRoutes.login;

      if (authState is AuthInitial || authState is AuthLoading) return null;

      if (authState is AuthUnauthenticated || authState is AuthError) {
        return isSplashPage || isLoginPage ? null : AppRoutes.login;
      }

      if (authState is AuthAuthenticated) {
        return isSplashPage || isLoginPage ? AppRoutes.home : null;
      }

      return null;
    },
    routes: [
      GoRoute(path: AppRoutes.splash, builder: (_, __) => const SplashScreen()),
      GoRoute(path: AppRoutes.login, builder: (_, __) => const LoginScreen()),
      GoRoute(path: AppRoutes.home, builder: (_, __) => const HomeScreen()),
      GoRoute(path: AppRoutes.cases, builder: (_, __) => const CasesScreen()),
      GoRoute(
        path: AppRoutes.caseDetail,
        builder: (_, state) {
          final id = int.parse(state.pathParameters['id']!);
          return CaseDetailScreen(caseId: id);
        },
      ),
      GoRoute(
        path: AppRoutes.hearings,
        builder: (_, __) => const HearingsScreen(),
      ),
      GoRoute(
        path: AppRoutes.hearingDetail,
        builder: (_, state) {
          final id = int.parse(state.pathParameters['id']!);
          return HearingDetailScreen(hearingId: id);
        },
      ),
      GoRoute(path: AppRoutes.bot, builder: (_, __) => const BotScreen()),
      GoRoute(
        path: AppRoutes.authorizations,
        builder: (_, __) => const AuthorizationsScreen(),
      ),
      GoRoute(
        path: AppRoutes.authorizationDetail,
        builder: (_, state) {
          final id = int.parse(state.pathParameters['id']!);
          return AuthorizationDetailScreen(id: id);
        },
      ),
      GoRoute(
        path: AppRoutes.documents,
        builder: (_, __) => const DocumentsScreen(),
      ),
      GoRoute(
        path: AppRoutes.documentDetail,
        builder: (_, state) {
          final id = int.parse(state.pathParameters['id']!);
          return DocumentDetailScreen(documentId: id);
        },
      ),
      GoRoute(
        path: AppRoutes.contracts,
        builder: (_, __) => const ContractsScreen(),
      ),
      GoRoute(
        path: AppRoutes.contractDetail,
        builder: (_, state) {
          final id = int.parse(state.pathParameters['id']!);
          return ContractDetailScreen(contractId: id);
        },
      ),
      GoRoute(
        path: AppRoutes.consultations,
        builder: (_, __) => const ConsultationsScreen(),
      ),
      GoRoute(
        path: AppRoutes.consultationDetail,
        builder: (_, state) {
          final id = int.parse(state.pathParameters['id']!);
          return ConsultationDetailScreen(consultationId: id);
        },
      ),
      GoRoute(
        path: AppRoutes.profile,
        builder: (_, __) => const ProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.notifications,
        builder: (_, __) => const NotificationsScreen(),
      ),
      GoRoute(
        path: AppRoutes.laws,
        builder: (_, __) => const LawsLibraryScreen(),
      ),
      GoRoute(
        path: AppRoutes.lawDetail,
        builder: (_, state) {
          final law = state.extra as Law;
          return LawDetailsScreen(law: law);
        },
      ),
      GoRoute(
        path: AppRoutes.calendar,
        builder: (_, __) => const CalendarScreen(),
      ),
    ],
  );
});

// ─── Listenable لـ GoRouter يراقب تغييرات الـ auth ───────────────────────────

class _AuthNotifierListenable extends ChangeNotifier {
  _AuthNotifierListenable(Ref ref) {
    ref.listen<AuthState>(authProvider, (_, __) => notifyListeners());
  }
}
