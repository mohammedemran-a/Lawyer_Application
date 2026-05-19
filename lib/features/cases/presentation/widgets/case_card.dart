import 'package:flutter/material.dart';
import '../../domain/entities/case.dart';

class CaseCard extends StatelessWidget {
  final Case caseModel;
  final VoidCallback? onTap;

  const CaseCard({super.key, required this.caseModel, this.onTap});

  static const _orange = Color(0xFFD4A24C);

  Color _statusColor(String? status) {
    return switch (status) {
      'قيد النظر' => Colors.orange,
      'منتهية بحكم' => Colors.red,
      'منتهية بصلح' || 'منتهية بتنازل' => Colors.green,
      'مغلقة' => Colors.blueGrey,
      'معلقة' || 'مؤجلة' || 'متوقفة' => Colors.grey,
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
                  const Icon(Icons.balance_outlined, color: _orange, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        children: [
                          const TextSpan(
                            text: 'رقم القضية: ',
                            style: TextStyle(
                              fontWeight: FontWeight.normal,
                              fontSize: 13,
                              color: Colors.grey,
                            ),
                          ),
                          TextSpan(
                            text: caseModel.caseNumber,
                            style: const TextStyle(
                              fontWeight: FontWeight.normal,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (caseModel.status != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: _statusColor(
                          caseModel.status,
                        ).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: _statusColor(caseModel.status),
                          width: 0.8,
                        ),
                      ),
                      child: Text(
                        caseModel.status!,
                        style: TextStyle(
                          fontSize: 11,
                          color: _statusColor(caseModel.status),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
              if (caseModel.title != null) ...[
                const SizedBox(height: 6),
                Text(
                  caseModel.title!,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF555555),
                  ),
                ),
              ],
              if (caseModel.court != null) ...[
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 13,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      caseModel.court!['name'] ?? '',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
