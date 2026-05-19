import 'package:flutter/material.dart';
import '../../domain/entities/contract.dart';

class ContractCard extends StatelessWidget {
  final Contract contract;
  final VoidCallback? onTap;

  const ContractCard({super.key, required this.contract, this.onTap});

  static const _orange = Color(0xFFD4A24C);

  Color _statusColor(String? status) {
    return switch (status) {
      'استلام الطلب' => Colors.blueGrey,
      'قيد الصياغة' => Colors.orange,
      'قيد المراجعة' => Colors.blue,
      'مسلّم' => Colors.teal,
      'مبرم' => Colors.green,
      _ => Colors.blueGrey,
    };
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _statusColor(contract.status);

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
                    Icons.request_quote_outlined,
                    color: _orange,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      contract.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ),
                  if (contract.status != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: statusColor, width: 0.8),
                      ),
                      child: Text(
                        contract.status!,
                        style: TextStyle(
                          fontSize: 11,
                          color: statusColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
              if (contract.contractType != null) ...[
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(
                      Icons.category_outlined,
                      size: 13,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      contract.contractType!,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ],
              if (contract.endDate != null) ...[
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today_outlined,
                      size: 13,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'ينتهي: ${contract.endDate}',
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
                    '${contract.filesCount} ملف',
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  if (contract.versionsCount != null) ...[
                    const SizedBox(width: 12),
                    const Icon(Icons.history, size: 13, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(
                      '${contract.versionsCount} إصدار',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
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
