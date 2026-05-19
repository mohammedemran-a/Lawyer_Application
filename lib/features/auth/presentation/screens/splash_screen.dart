import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../state/auth_provider.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _logoAnimation;
  late Animation<double> _balanceAnimation;
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _logoAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
    );

    _balanceAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
    );

    _animationController.forward();

    _navigationTimer = Timer(const Duration(seconds: 3), _navigateToNextScreen);
  }

  void _navigateToNextScreen() {
    if (!mounted) {
      return;
    }
    final authState = ref.read(authProvider);
    if (authState is AuthAuthenticated) {
      context.go('/home');
    } else {
      context.go('/login');
    }
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AuthState>(authProvider, (_, __) {});

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF1E1E1E) : AppColors.primary;
    final iconColor = isDark ? AppColors.primary : Colors.white;
    final iconBgColor =
        isDark
            ? AppColors.primary.withValues(alpha: 0.15)
            : Colors.white.withValues(alpha: 0.2);
    final textColor = isDark ? AppColors.primary : Colors.white;
    final subtitleColor = isDark ? Colors.grey : Colors.white70;

    return Scaffold(
      backgroundColor: bgColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),

            // ─── شعار المكتب ─────────────────────────────────
            AnimatedBuilder(
              animation: _logoAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _logoAnimation.value,
                  child: Opacity(
                    opacity: _logoAnimation.value,
                    child: Container(
                      width: 180,
                      height: 180,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.2),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Image(
                          image: AssetImage('assets/images/nothumb.png'),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 32),

            // ─── أيقونة الميزان ───────────────────────────────
            AnimatedBuilder(
              animation: _balanceAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _balanceAnimation.value,
                  child: Opacity(
                    opacity: _balanceAnimation.value,
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: iconBgColor,
                      ),
                      child: Icon(Icons.balance, color: iconColor, size: 40),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),

            // ─── اسم التطبيق ──────────────────────────────────
            AnimatedBuilder(
              animation: _balanceAnimation,
              builder: (context, child) {
                return Opacity(
                  opacity: _balanceAnimation.value,
                  child: Text(
                    'المكتب القانوني',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                      fontFamily: 'Cairo',
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 8),

            // ─── الوصف ────────────────────────────────────────
            AnimatedBuilder(
              animation: _balanceAnimation,
              builder: (context, child) {
                return Opacity(
                  opacity: _balanceAnimation.value,
                  child: Text(
                    'للمحاماة والاستشارات القانونية',
                    style: TextStyle(
                      fontSize: 14,
                      color: subtitleColor,
                      fontFamily: 'Cairo',
                    ),
                  ),
                );
              },
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
