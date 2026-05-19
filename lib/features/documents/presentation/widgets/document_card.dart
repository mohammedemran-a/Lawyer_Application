import 'package:flutter/material.dart';
import '../../domain/entities/document.dart';

class DocumentCard extends StatelessWidget {
  final Document document;
  final VoidCallback? onTap;

  const DocumentCard({super.key, required this.document, this.onTap});

  static const _orange = Color(0xFFD4A24C);

  Color _typeColor(String? type) {
    return switch (type) {
      'عريضة' => Colors.blue,
      'حكم' => Colors.red,
      'محضر' => Colors.purple,
      'مستند' => Colors.teal,
      _ => Colors.blueGrey,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.description_outlined,
                    color: _orange,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      document.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ),
                  if (document.docType != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: _typeColor(
                          document.docType,
                        ).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: _typeColor(document.docType),
                          width: 0.8,
                        ),
                      ),
                      child: Text(
                        document.docType!,
                        style: TextStyle(
                          fontSize: 11,
                          color: _typeColor(document.docType),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
              if (document.legalCase != null) ...[
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(
                      Icons.balance_outlined,
                      size: 13,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      document.legalCase!['case_number'] ?? '',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.attach_file, size: 13, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(
                    '${document.filesCount} ملف',
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  if (document.isMissing) ...[
                    const SizedBox(width: 12),
                    const Icon(
                      Icons.warning_amber_outlined,
                      size: 13,
                      color: Colors.orange,
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      'مفقود',
                      style: TextStyle(fontSize: 12, color: Colors.orange),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
