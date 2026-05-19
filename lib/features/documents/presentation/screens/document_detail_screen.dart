import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../state/documents_provider.dart';

class DocumentDetailScreen extends ConsumerWidget {
  final int documentId;
  const DocumentDetailScreen({super.key, required this.documentId});

  static const _orange = Color(0xFFD4A24C);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final docAsync = ref.watch(documentDetailProvider(documentId));

    return Scaffold(
      appBar: AppBar(
        title: docAsync.maybeWhen(
          data: (d) => Text(d.name),
          orElse: () => const Text('تفاصيل المستند'),
        ),
        backgroundColor: _orange,
        foregroundColor: Colors.white,
      ),
      body: docAsync.when(
        loading: () => const LoadingWidget(),
        error:
            (e, _) => AppErrorWidget(
              message: 'تعذر تحميل تفاصيل المستند',
              onRetry: () => ref.invalidate(documentDetailProvider(documentId)),
            ),
        data:
            (doc) => ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _infoCard('معلومات المستند', [
                  _row('الاسم', doc.name),
                  if (doc.docType != null) _row('النوع', doc.docType!),
                  if (doc.uploadAt != null) _row('تاريخ الرفع', doc.uploadAt!),
                  if (doc.createdAt != null)
                    _row('تاريخ الإنشاء', doc.createdAt!),
                  _row('الحالة', doc.isMissing ? 'مفقود' : 'موجود'),
                ]),
                if (doc.legalCase != null)
                  _infoCard('القضية', [
                    _row('رقم القضية', doc.legalCase!['case_number'] ?? ''),
                  ]),
                if (doc.client != null)
                  _infoCard('العميل', [
                    _row('الاسم', doc.client!['name'] ?? ''),
                  ]),
                if (doc.lawyer != null)
                  _infoCard('المحامي', [
                    _row('الاسم', doc.lawyer!['name'] ?? ''),
                  ]),
                if (doc.notes != null)
                  _infoCard('ملاحظات', [
                    Text(doc.notes!, style: const TextStyle(fontSize: 14)),
                  ]),
                if (doc.files.isNotEmpty)
                  _infoCard(
                    'الملفات (${doc.filesCount})',
                    doc.files.map((url) => _fileRow(url)).toList(),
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
}
