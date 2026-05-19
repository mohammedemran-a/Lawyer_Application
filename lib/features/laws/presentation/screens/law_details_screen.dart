import 'package:flutter/material.dart';
import '../../domain/entities/law.dart';

class LawDetailsScreen extends StatelessWidget {
  final Law law;

  const LawDetailsScreen({super.key, required this.law});

  static const _orange = Color(0xFFD4A24C);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل القانون'),
        backgroundColor: _orange,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─── Header Info ───────────────────────────────────────
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _orange.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _orange.withValues(alpha: 0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    law.lawTitle,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: _orange,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (law.lawNumber != null)
                    _InfoRow(label: 'رقم القانون:', value: law.lawNumber!),
                  if (law.lawCategory != null)
                    _InfoRow(label: 'التصنيف:', value: law.lawCategory!),
                  if (law.issueDate != null)
                    _InfoRow(label: 'تاريخ الإصدار:', value: law.issueDate!),
                  if (law.amendmentDate != null)
                    _InfoRow(label: 'تاريخ التعديل:', value: law.amendmentDate!),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // ─── Description ───────────────────────────────────────
            const Text(
              'نص القانون / الوصف:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              law.lawDescription ?? 'لا يوجد وصف متاح.',
              style: const TextStyle(
                fontSize: 15,
                height: 1.6,
                color: Colors.black87,
              ),
            ),
            
            const SizedBox(height: 32),
            
            // ─── Attachment Action ─────────────────────────────────
            if (law.attachmentUrl != null)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                  },
                  icon: const Icon(Icons.download_for_offline),
                  label: const Text('تحميل المرفق (PDF)'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _orange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Colors.black54,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
