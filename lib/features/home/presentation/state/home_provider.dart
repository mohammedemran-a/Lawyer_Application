import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../auth/presentation/state/auth_provider.dart';

/// يحدد نوع المستخدم الحالي من authProvider
final userTypeProvider = Provider<String?>((ref) {
  final authState = ref.watch(authProvider);
  if (authState is AuthAuthenticated) {
    return authState.user.userType;
  }
  return null;
});
