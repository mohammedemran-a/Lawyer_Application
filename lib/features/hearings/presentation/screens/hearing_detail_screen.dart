import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../state/hearings_provider.dart';

class HearingDetailScreen extends ConsumerWidget {
  final int hearingId;
  const HearingDetailScreen({super.key, required this.hearingId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hearingAsync = ref.watch(hearingDetailProvider(hearingId));

    return Scaffold(
      appBar: AppBar(
        title: hearingAsync.maybeWhen(
          data:
              (h) => Text(
                h.conter != null ? 'جلسة رقم ${h.conter}' : 'تفاصيل الجلسة',
              ),
          orElse: () => const Text('تفاصيل الجلسة'),
        ),
        backgroundColor: const Color(0xFFD4A24C),
        foregroundColor: Colors.white,
      ),
      body: hearingAsync.when(
        loading: () => const LoadingWidget(),
        error:
            (e, _) => AppErrorWidget(
              message: 'تعذر تحميل تفاصيل الجلسة',
              onRetry: () => ref.invalidate(hearingDetailProvider(hearingId)),
            ),
        data:
            (h) => ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _infoCard('معلومات الجلسة', [
                  if (h.hearingDatetime != null)
                    _row('التاريخ', h.hearingDatetime!),
                  if (h.judgeName != null) _row('القاضي', h.judgeName!),
                  if (h.opponentName != null) _row('الخصم', h.opponentName!),
                  if (h.caseSubject != null) _row('الموضوع', h.caseSubject!),
                  if (h.postponedTo != null) _row('مؤجلة إلى', h.postponedTo!),
                ]),
                if (h.legalCase != null)
                  _infoCard('القضية', [
                    _row('رقم القضية', h.legalCase!['case_number'] ?? ''),
                    if (h.legalCase!['title'] != null)
                      _row('الموضوع', h.legalCase!['title']),
                  ]),
                if (h.decision != null)
                  _infoCard('قرار المحكمة', [
                    Text(h.decision!, style: const TextStyle(fontSize: 14)),
                  ]),
                if (h.requiredAction != null)
                  _infoCard('المطلوب من المحامي', [
                    Text(
                      h.requiredAction!,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ]),
                if (h.clientRequired != null)
                  _infoCard('المطلوب من العميل', [
                    Text(
                      h.clientRequired!,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ]),
                if (h.notes != null)
                  _infoCard('ملاحظات', [
                    Text(h.notes!, style: const TextStyle(fontSize: 14)),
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
