import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/providers/core_providers.dart';
import '../../data/data_sources/auth_remote_data_source.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/login.dart';
import '../../domain/usecases/logout.dart';
import '../../../notifications/data/services/notification_service.dart';

// ─── Providers للطبقات ───────────────────────────────────────────────────────

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  final client = ref.watch(apiClientProvider);
  return AuthRemoteDataSource(client);
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final dataSource = ref.watch(authRemoteDataSourceProvider);
  return AuthRepositoryImpl(dataSource);
});

final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  return LoginUseCase(ref.watch(authRepositoryProvider));
});

final logoutUseCaseProvider = Provider<LogoutUseCase>((ref) {
  return LogoutUseCase(ref.watch(authRepositoryProvider));
});

// ─── Auth State ───────────────────────────────────────────────────────────────

sealed class AuthState {
  const AuthState();
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class AuthAuthenticated extends AuthState {
  final User user;
  const AuthAuthenticated(this.user);
}

class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}

class AuthError extends AuthState {
  final String message;
  const AuthError(this.message);
}

// ─── Auth Notifier ────────────────────────────────────────────────────────────

class AuthNotifier extends StateNotifier<AuthState> {
  final LoginUseCase _login;
  final LogoutUseCase _logout;
  final AuthRepository _repository;
  final NotificationService _notificationService;

  AuthNotifier({
    required LoginUseCase login,
    required LogoutUseCase logout,
    required AuthRepository repository,
    required NotificationService notificationService,
  }) : _login = login,
       _logout = logout,
       _repository = repository,
       _notificationService = notificationService,
       super(const AuthInitial()) {
    _checkSession();
  }

  Future<void> _checkSession() async {
    final user = await _repository.getCurrentUser();
    if (user != null) {
      state = AuthAuthenticated(user);
      // تحديث التوكن في كل مرة يفتح فيها التطبيق وهو مسجل دخول
      _notificationService.uploadToken();
    } else {
      state = const AuthUnauthenticated();
    }
  }

  Future<void> login(String email, String password, {String? userType}) async {
    state = const AuthLoading();
    try {
      final user = await _login(email, password, userType: userType);
      state = AuthAuthenticated(user);
      // إرسال توكن الجهاز بعد تسجيل الدخول الناجح
      await _notificationService.uploadToken();
    } on Failure catch (e) {
      state = AuthError(e.message);
    } catch (_) {
      state = const AuthError('حدث خطأ غير متوقع');
    }
  }

  Future<void> logout() async {
    await _logout();
    state = const AuthUnauthenticated();
  }
}

// ─── Main Auth Provider ───────────────────────────────────────────────────────

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(
    login: ref.watch(loginUseCaseProvider),
    logout: ref.watch(logoutUseCaseProvider),
    repository: ref.watch(authRepositoryProvider),
    notificationService: ref.watch(notificationServiceProvider),
  );
});
