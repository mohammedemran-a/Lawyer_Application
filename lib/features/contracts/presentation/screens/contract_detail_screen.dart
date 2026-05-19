import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../state/contracts_provider.dart';

class ContractDetailScreen extends ConsumerWidget {
  final int contractId;
  const ContractDetailScreen({super.key, required this.contractId});

  static const _orange = Color(0xFFD4A24C);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final contractAsync = ref.watch(contractDetailProvider(contractId));

    return Scaffold(
      appBar: AppBar(
        title: contractAsync.maybeWhen(
          data: (contract) => Text(contract.title),
          orElse: () => const Text('تفاصيل العقد'),
        ),
        backgroundColor: _orange,
        foregroundColor: Colors.white,
      ),
      body: contractAsync.when(
        loading: () => const LoadingWidget(),
        error:
            (e, _) => AppErrorWidget(
              message: 'تعذر تحميل تفاصيل العقد',
              onRetry: () => ref.invalidate(contractDetailProvider(contractId)),
            ),
        data:
            (contract) => ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _infoCard('معلومات العقد', [
                  _row('العنوان', contract.title),
                  if (contract.contractType != null)
                    _row('النوع', contract.contractType!),
                  if (contract.status != null) _row('الحالة', contract.status!),
                  if (contract.value != null) _row('القيمة', contract.value!),
                  if (contract.createdAt != null)
                    _row('تاريخ الإنشاء', contract.createdAt!),
                ]),
                _infoCard('التواريخ', [
                  if (contract.startDate != null)
                    _row('بداية السريان', contract.startDate!),
                  if (contract.endDate != null)
                    _row('تاريخ الانتهاء', contract.endDate!),
                  if (contract.renewalDate != null)
                    _row('تاريخ التجديد', contract.renewalDate!),
                  if (contract.signedAt != null)
                    _row('تاريخ التوقيع', contract.signedAt!),
                ]),
                if (contract.client != null)
                  _infoCard('العميل', [
                    _row('الاسم', contract.client!['name'] ?? ''),
                    if (contract.client!['phone'] != null)
                      _row('الهاتف', contract.client!['phone']),
                  ]),
                if (contract.assignedLawyer != null)
                  _infoCard('المحامي المسؤول', [
                    _row('الاسم', contract.assignedLawyer!['name'] ?? ''),
                  ]),
                if (contract.currentWorkflow != null)
                  _infoCard('مرحلة المتابعة الحالية', [
                    if (contract.currentWorkflow!['stage'] != null)
                      _row('المرحلة', contract.currentWorkflow!['stage']),
                    if (contract.currentWorkflow!['state'] != null)
                      _row('الحالة', contract.currentWorkflow!['state']),
                    if (contract.currentWorkflow!['started_at'] != null)
                      _row('بدأت في', contract.currentWorkflow!['started_at']),
                  ]),
                if (contract.tags.isNotEmpty)
                  _infoCard(
                    'العلامات',
                    contract.tags
                        .map((tag) => _row('علامة', tag['name'] ?? ''))
                        .toList(),
                  ),
                if (contract.paymentSchedule.isNotEmpty)
                  _infoCard(
                    'جدول السداد',
                    contract.paymentSchedule.entries
                        .map((entry) => _row(entry.key, entry.value.toString()))
                        .toList(),
                  ),
                if ((contract.content ?? '').isNotEmpty)
                  _infoCard('نص العقد', [
                    Text(
                      _stripHtml(contract.content!),
                      style: const TextStyle(fontSize: 14, height: 1.5),
                    ),
                  ]),
                if (contract.currentVersion != null)
                  _infoCard('الإصدار الحالي', [
                    if (contract.currentVersion!['version_number'] != null)
                      _row(
                        'رقم الإصدار',
                        contract.currentVersion!['version_number'].toString(),
                      ),
                    if (contract.currentVersion!['change_summary'] != null)
                      _row(
                        'ملخص التغيير',
                        contract.currentVersion!['change_summary'],
                      ),
                  ]),
                if (contract.notes != null)
                  _infoCard('ملاحظات', [
                    Text(contract.notes!, style: const TextStyle(fontSize: 14)),
                  ]),
                if (contract.files.isNotEmpty)
                  _infoCard(
                    'المرفقات (${contract.filesCount})',
                    contract.files.map((url) => _fileRow(url)).toList(),
                  ),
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

  Widget _fileRow(String url) {
    final fileName = url.split('/').last;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const Icon(
            Icons.insert_drive_file_outlined,
            size: 16,
            color: _orange,
          ),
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

  String _stripHtml(String value) {
    return value
        .replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), '\n')
        .replaceAll(RegExp(r'</p>', caseSensitive: false), '\n')
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .trim();
  }
}
