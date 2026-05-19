import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../auth/presentation/state/auth_provider.dart';
import '../../../../core/providers/theme_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  static const _orange = Color(0xFFD4A24C);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

    if (authState is! AuthAuthenticated) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final user = authState.user;
    final profile = user.profile;

    return Scaffold(
      appBar: AppBar(
        title: const Text('الملف الشخصي'),
        backgroundColor: _orange,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ─── Avatar + الاسم ───────────────────────────────────
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 48,
                  backgroundColor: _orange,
                  child: Text(
                    user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
                    style: const TextStyle(
                      fontSize: 36,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  user.name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _orange.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: _orange, width: 0.8),
                  ),
                  child: Text(
                    _userTypeLabel(user.userType),
                    style: const TextStyle(
                      color: _orange,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // ─── إعدادات المظهر (Accordion) ───────────────────────
          _accordionCard('إعدادات المظهر', Icons.palette_outlined, [
            Consumer(
              builder: (context, ref, _) {
                final themeMode = ref.watch(themeModeProvider);
                final isDark = themeMode == ThemeMode.dark;
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    isDark
                        ? Icons.dark_mode_outlined
                        : Icons.light_mode_outlined,
                    color: _orange,
                  ),
                  title: Text(
                    isDark ? 'الوضع الليلي' : 'الوضع النهاري',
                    style: const TextStyle(fontSize: 14),
                  ),
                  trailing: Switch(
                    value: isDark,
                    activeColor: _orange,
                    onChanged:
                        (_) => ref.read(themeModeProvider.notifier).toggle(),
                  ),
                );
              },
            ),
          ]),

          // ─── بيانات الحساب (Accordion) ────────────────────────
          _accordionCard('بيانات الحساب', Icons.account_circle_outlined, [
            _row(Icons.email_outlined, 'البريد الإلكتروني', user.email),
            _row(
              Icons.verified_user_outlined,
              'الحالة',
              user.isActive ? 'نشط' : 'غير نشط',
              valueColor: user.isActive ? Colors.green : Colors.red,
            ),
          ]),

          // ─── بيانات المحامي (Accordion) ───────────────────────
          if (user.isLawyer && profile.isNotEmpty)
            _accordionCard('بيانات المحامي', Icons.gavel_outlined, [
              if (profile['grade'] != null)
                _row(
                  Icons.workspace_premium_outlined,
                  'الدرجة',
                  profile['grade'],
                ),
              if (profile['city'] != null)
                _row(Icons.location_city_outlined, 'المدينة', profile['city']),
              if (profile['address'] != null)
                _row(Icons.home_outlined, 'العنوان', profile['address']),
              if (profile['phone_1'] != null)
                _row(Icons.phone_outlined, 'الهاتف', profile['phone_1']),
              if (profile['phone_2'] != null)
                _row(Icons.phone_outlined, 'هاتف 2', profile['phone_2']),
              if (profile['joined_at'] != null)
                _row(
                  Icons.calendar_today_outlined,
                  'تاريخ الانضمام',
                  profile['joined_at'],
                ),
            ]),

          // ─── بيانات العميل (Accordion) ────────────────────────
          if (user.isClient && profile.isNotEmpty)
            _accordionCard('بيانات العميل', Icons.person_pin_outlined, [
              if (profile['type'] != null)
                _row(Icons.person_outline, 'النوع', profile['type']),
              if (profile['city'] != null)
                _row(Icons.location_city_outlined, 'المدينة', profile['city']),
              if (profile['address'] != null)
                _row(Icons.home_outlined, 'العنوان', profile['address']),
              if (profile['phone'] != null)
                _row(Icons.phone_outlined, 'الهاتف', profile['phone']),
            ]),

          const SizedBox(height: 16),

          // ─── زر تسجيل الخروج ─────────────────────────────────
          OutlinedButton.icon(
            onPressed: () => _confirmLogout(context, ref),
            icon: const Icon(Icons.logout, color: Colors.red),
            label: const Text(
              'تسجيل الخروج',
              style: TextStyle(color: Colors.red),
            ),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.red),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _userTypeLabel(String type) => switch (type) {
    'lawyer' => 'محامي',
    'client' => 'عميل',
    _ => 'مدير',
  };

  Widget _accordionCard(String title, IconData icon, List<Widget> children) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        leading: Icon(icon, color: _orange),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        shape: const Border(), // إزالة الحدود الافتراضية عند الفتح
        childrenPadding: const EdgeInsets.all(16),
        children: children,
      ),
    );
  }

  Widget _row(IconData icon, String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 18, color: _orange),
          const SizedBox(width: 10),
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: valueColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _confirmLogout(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder:
          (ctx) => AlertDialog(
            title: const Text('تسجيل الخروج'),
            content: const Text('هل أنت متأكد من تسجيل الخروج؟'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('إلغاء'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(ctx);
                  ref.read(authProvider.notifier).logout();
                },
                child: const Text('خروج', style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
    );
  }
}
