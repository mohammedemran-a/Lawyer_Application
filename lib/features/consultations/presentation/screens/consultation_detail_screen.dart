import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../state/consultations_provider.dart';

class ConsultationDetailScreen extends ConsumerWidget {
  final int consultationId;
  const ConsultationDetailScreen({super.key, required this.consultationId});

  static const _orange = Color(0xFFD4A24C);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final consultationAsync = ref.watch(
      consultationDetailProvider(consultationId),
    );

    return Scaffold(
      appBar: AppBar(
        title: consultationAsync.maybeWhen(
          data: (consultation) => Text(consultation.title),
          orElse: () => const Text('تفاصيل الاستشارة'),
        ),
        backgroundColor: _orange,
        foregroundColor: Colors.white,
      ),
      body: consultationAsync.when(
        loading: () => const LoadingWidget(),
        error:
            (e, _) => AppErrorWidget(
              message: 'تعذر تحميل تفاصيل الاستشارة',
              onRetry:
                  () => ref.invalidate(
                    consultationDetailProvider(consultationId),
                  ),
            ),
        data:
            (consultation) => ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _infoCard('معلومات الاستشارة', [
                  _row('العنوان', consultation.title),
                  if (consultation.type != null)
                    _row('النوع', consultation.type!),
                  if (consultation.status != null)
                    _row('الحالة', consultation.status!),
                  if (consultation.stage != null)
                    _row('المرحلة', consultation.stage!),
                  if (consultation.consultationDate != null)
                    _row('الموعد', consultation.consultationDate!),
                ]),
                if (consultation.client != null)
                  _infoCard('العميل', [
                    _row('الاسم', consultation.client!['name'] ?? ''),
                    if (consultation.client!['phone'] != null)
                      _row('الهاتف', consultation.client!['phone']),
                  ]),
                if (consultation.assignedLawyer != null)
                  _infoCard('المحامي المسؤول', [
                    _row('الاسم', consultation.assignedLawyer!['name'] ?? ''),
                  ]),
                _infoCard('السداد والتكلفة', [
                  if (consultation.durationMinutes != null)
                    _row('المدة', '${consultation.durationMinutes} دقيقة'),
                  if (consultation.costPerMinute != null)
                    _row('تكلفة الدقيقة', '${consultation.costPerMinute} ر.ي'),
                  if (consultation.totalCost != null)
                    _row('الإجمالي', '${consultation.totalCost} ر.ي'),
                  if (consultation.paymentStatus != null)
                    _row('حالة السداد', consultation.paymentStatus!),
                  if (consultation.paymentMethod != null)
                    _row('طريقة الدفع', consultation.paymentMethod!),
                  if (consultation.invoiceNumber != null)
                    _row('رقم الفاتورة', consultation.invoiceNumber!),
                ]),
                if (consultation.zoomMeetingId != null ||
                    consultation.zoomJoinUrl != null ||
                    consultation.videoLink != null)
                  _infoCard('بيانات الاجتماع الإلكتروني', [
                    if (consultation.videoPlatform != null)
                      _row('المنصة', consultation.videoPlatform!),
                    if (consultation.zoomMeetingId != null)
                      _row('معرف الاجتماع', consultation.zoomMeetingId!),
                    if (consultation.zoomPassword != null)
                      _row('كلمة المرور', consultation.zoomPassword!),
                    if (consultation.zoomJoinUrl != null)
                      _row('رابط الانضمام', consultation.zoomJoinUrl!),
                    if (consultation.videoLink != null)
                      _row('رابط الاجتماع', consultation.videoLink!),
                  ]),
                if (consultation.tags.isNotEmpty)
                  _infoCard(
                    'العلامات',
                    consultation.tags
                        .map((tag) => _row('علامة', tag['name'] ?? ''))
                        .toList(),
                  ),
                if ((consultation.subject ?? '').isNotEmpty)
                  _infoCard('موضوع الاستشارة', [
                    Text(
                      consultation.subject!,
                      style: const TextStyle(fontSize: 14, height: 1.5),
                    ),
                  ]),
                if ((consultation.content ?? '').isNotEmpty)
                  _infoCard('نص الاستشارة', [
                    Text(
                      _stripHtml(consultation.content!),
                      style: const TextStyle(fontSize: 14, height: 1.5),
                    ),
                  ]),
                if ((consultation.summary ?? '').isNotEmpty)
                  _infoCard('الملخص', [
                    Text(
                      consultation.summary!,
                      style: const TextStyle(fontSize: 14, height: 1.5),
                    ),
                  ]),
                if (consultation.notes != null)
                  _infoCard('ملاحظات', [
                    Text(
                      consultation.notes!,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ]),
              ],
            ),
      ),
    );
  }

  Widget _infoCard(String title, List<Widget> children) {
    if (children.isEmpty) {
      return const SizedBox.shrink();
    }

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
            width: 115,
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

  String _stripHtml(String value) {
    return value
        .replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), '\n')
        .replaceAll(RegExp(r'</p>', caseSensitive: false), '\n')
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .trim();
  }
}
