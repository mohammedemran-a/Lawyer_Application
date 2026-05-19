import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../state/auth_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _obscurePassword = true;
  String _selectedType = 'client';

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  void _onLogin() {
    if (!_formKey.currentState!.validate()) return;
    ref
        .read(authProvider.notifier)
        .login(
          _emailCtrl.text.trim(),
          _passwordCtrl.text,
          userType: _selectedType,
        );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AuthState>(authProvider, (_, state) {
      if (state is AuthError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(state.message), backgroundColor: Colors.red),
        );
      }
    });

    final isLoading = ref.watch(authProvider) is AuthLoading;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ─── أيقونة الميزان ───────────────────────────
                Center(
                  child: Container(
                    width: 72,
                    height: 72,
                    decoration: const BoxDecoration(
                      color: AppColors.primaryBg,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.balance_outlined,
                      color: AppColors.primary,
                      size: 36,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // ─── العنوان ──────────────────────────────────
                const Text(
                  'الدخول إلى حسابك',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'قم بتسجيل الدخول للوصول إلى لوحة التحكم القانونية الخاصة بك',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: AppColors.textGrey),
                ),
                const SizedBox(height: 28),

                // ─── اختيار نوع المستخدم ──────────────────────
                _buildUserTypeSelector(),
                const SizedBox(height: 28),

                // ─── البريد الإلكتروني ────────────────────────
                const Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    'البريد الإلكتروني',
                    style: TextStyle(fontSize: 13, color: AppColors.textGrey),
                  ),
                ),
                const SizedBox(height: 6),
                _buildEmailField(),
                const SizedBox(height: 20),

                // ─── كلمة المرور ──────────────────────────────
                const Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    'كلمة المرور',
                    style: TextStyle(fontSize: 13, color: AppColors.textGrey),
                  ),
                ),
                const SizedBox(height: 6),
                _buildPasswordField(),
                const SizedBox(height: 32),

                // ─── زر تسجيل الدخول ─────────────────────────
                _buildLoginButton(isLoading),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ─── اختيار نوع المستخدم ─────────────────────────────────────────────────

  Widget _buildUserTypeSelector() {
    return Row(
      children: [
        _typeButton(type: 'client', label: 'عميل', icon: Icons.person_outline),
        const SizedBox(width: 12),
        _typeButton(type: 'lawyer', label: 'محامي', icon: Icons.gavel_outlined),
      ],
    );
  }

  Widget _typeButton({
    required String type,
    required String label,
    required IconData icon,
  }) {
    final selected = _selectedType == type;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedType = type),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color:
                selected
                    ? AppColors.primary
                    : (isDark ? const Color(0xFF2C2C2C) : Colors.white),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color:
                  selected
                      ? AppColors.primary
                      : (isDark ? Colors.grey.shade700 : Colors.grey.shade300),
            ),
            boxShadow:
                selected
                    ? [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ]
                    : [],
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: selected ? Colors.white : AppColors.primary,
                size: 28,
              ),
              const SizedBox(height: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color:
                      selected
                          ? Colors.white
                          : Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── حقل البريد ──────────────────────────────────────────────────────────
  // في RTL: prefixIcon يظهر على اليمين تلقائياً

  Widget _buildEmailField() {
    return TextFormField(
      controller: _emailCtrl,
      keyboardType: TextInputType.emailAddress,
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.right,
      decoration: _inputDecoration(
        prefixIcon: const Icon(
          Icons.mail_outline,
          color: AppColors.primary,
          size: 22,
        ),
      ),
      validator: (v) {
        if (v == null || v.isEmpty) return 'الرجاء إدخال البريد الإلكتروني';
        final emailRegex = RegExp(r'^[\w\-.]+@([\w\-]+\.)+[\w\-]{2,4}$');
        if (!emailRegex.hasMatch(v)) return 'البريد الإلكتروني غير صحيح';
        return null;
      },
    );
  }

  // ─── حقل كلمة المرور ─────────────────────────────────────────────────────
  // في RTL: prefixIcon يظهر على اليمين تلقائياً

  Widget _buildPasswordField() {
    return TextFormField(
      controller: _passwordCtrl,
      obscureText: _obscurePassword,
      decoration: _inputDecoration(
        prefixIcon: IconButton(
          icon: Icon(
            _obscurePassword
                ? Icons
                    .visibility_off_outlined // مخفية → أيقونة العين المشطوبة
                : Icons.visibility_outlined, // ظاهرة → أيقونة العين المفتوحة
            color: AppColors.primary,
            size: 22,
          ),
          onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
        ),
      ),
      validator: (v) {
        if (v == null || v.isEmpty) return 'الرجاء إدخال كلمة المرور';
        if (v.length < 6) return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
        return null;
      },
    );
  }

  // ─── InputDecoration موحد ─────────────────────────────────────────────────

  InputDecoration _inputDecoration({Widget? prefixIcon}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InputDecoration(
      prefixIcon: prefixIcon,
      filled: true,
      fillColor: isDark ? const Color(0xFF2C2C2C) : Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primary),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red, width: 2),
      ),
    );
  }

  // ─── زر تسجيل الدخول ─────────────────────────────────────────────────────

  Widget _buildLoginButton(bool isLoading) {
    return SizedBox(
      height: 54,
      child: ElevatedButton(
        onPressed: isLoading ? null : _onLogin,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.primary.withValues(alpha: 0.6),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child:
            isLoading
                ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2.5,
                  ),
                )
                : const Text(
                  'تسجيل الدخول',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
      ),
    );
  }
}
