import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../state/authorizations_provider.dart';

class AuthorizationDetailScreen extends ConsumerWidget {
  final int id;
  const AuthorizationDetailScreen({super.key, required this.id});

  static const _orange = Color(0xFFD4A24C);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authAsync = ref.watch(authorizationDetailProvider(id));

    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل التوكيل'),
        backgroundColor: _orange,
        foregroundColor: Colors.white,
      ),
      body: authAsync.when(
        loading: () => const LoadingWidget(),
        error:
            (e, _) => AppErrorWidget(
              message: 'تعذر تحميل تفاصيل التوكيل',
              onRetry: () => ref.invalidate(authorizationDetailProvider(id)),
            ),
        data:
            (auth) => ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _infoCard('معلومات التوكيل', [
                  if (auth.companyName != null)
                    _row('اسم الشركة', auth.companyName!),
                  if (auth.type != null) _row('النوع', auth.type!),
                  if (auth.authorizationNo != null)
                    _row('رقم التوكيل', auth.authorizationNo!),
                  if (auth.endDate != null)
                    _row('تاريخ الانتهاء', auth.endDate!),
                  if (auth.createdAt != null)
                    _row('تاريخ الإنشاء', auth.createdAt!),
                ]),
                if (auth.client != null)
                  _infoCard('العميل', [
                    _row('الاسم', auth.client!['name'] ?? ''),
                    if (auth.client!['phone'] != null)
                      _row('الهاتف', auth.client!['phone']),
                  ]),
                if (auth.lawyers.isNotEmpty)
                  _infoCard(
                    'المحامون',
                    auth.lawyers
                        .map((l) => _row('محامي', l['name'] ?? ''))
                        .toList(),
                  ),
                if (auth.authorizationNumbers.isNotEmpty)
                  _infoCard(
                    'التوكيلات',
                    auth.authorizationNumbers.map((n) {
                      final parts = [
                        if (n['authorization_no'] != null)
                          n['authorization_no'],
                        if (n['type'] != null) n['type'],
                        if (n['year'] != null) n['year'],
                      ].join(' | ');
                      return _row('توكيل', parts);
                    }).toList(),
                  ),
                if (auth.notes != null)
                  _infoCard('ملاحظات', [
                    Text(auth.notes!, style: const TextStyle(fontSize: 14)),
                  ]),
                if (auth.attachments.isNotEmpty)
                  _infoCard(
                    'المرفقات (${auth.attachments.length})',
                    auth.attachments.map((url) => _attachmentRow(url)).toList(),
                  ),
              ],
            ),
      ),
    );
  }

  Widget _infoCard(String title, List<Widget> children) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: _orange,
              ),
            ),
            const Divider(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: const TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  Widget _attachmentRow(String url) {
    final fileName = url.split('/').last;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const Icon(Icons.attach_file, size: 16, color: _orange),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              fileName,
              style: const TextStyle(fontSize: 13, color: Colors.blue),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
