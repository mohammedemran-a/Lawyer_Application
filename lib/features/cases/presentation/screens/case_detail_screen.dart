import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../state/cases_provider.dart';

class CaseDetailScreen extends ConsumerWidget {
  final int caseId;
  const CaseDetailScreen({super.key, required this.caseId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final caseAsync = ref.watch(caseDetailProvider(caseId));

    return Scaffold(
      appBar: AppBar(
        title: caseAsync.maybeWhen(
          data: (c) => Text(c.caseNumber),
          orElse: () => const Text('تفاصيل القضية'),
        ),
        backgroundColor: const Color(0xFFD4A24C),
        foregroundColor: Colors.white,
      ),
      body: caseAsync.when(
        loading: () => const LoadingWidget(),
        error:
            (e, _) => AppErrorWidget(
              message: 'تعذر تحميل تفاصيل القضية',
              onRetry: () => ref.invalidate(caseDetailProvider(caseId)),
            ),
        data:
            (c) => ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _infoCard('معلومات القضية', [
                  _row('رقم القضية', c.caseNumber),
                  if (c.title != null) _row('الموضوع', c.title!),
                  if (c.status != null) _row('الحالة', c.status!),
                  if (c.category != null) _row('التصنيف', c.category!),
                  if (c.clientRole != null) _row('صفة العميل', c.clientRole!),
                  if (c.opponentName != null) _row('الخصم', c.opponentName!),
                  if (c.receivedAt != null)
                    _row('تاريخ الاستلام', c.receivedAt!),
                ]),
                if (c.court != null)
                  _infoCard('المحكمة', [_row('الاسم', c.court!['name'] ?? '')]),
                if (c.lawyers.isNotEmpty)
                  _infoCard(
                    'المحامون',
                    c.lawyers
                        .map((l) => _row('محامي', l['name'] ?? ''))
                        .toList(),
                  ),
                if (c.caseNote != null)
                  _infoCard('ملاحظات', [
                    Text(c.caseNote!, style: const TextStyle(fontSize: 14)),
                  ]),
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
                color: Color(0xFFD4A24C),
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
}
