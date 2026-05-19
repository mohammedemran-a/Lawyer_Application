import 'package:flutter/material.dart';
import '../../domain/entities/consultation.dart';

class ConsultationCard extends StatelessWidget {
  final Consultation consultation;
  final VoidCallback? onTap;

  const ConsultationCard({
    super.key,
    required this.consultation,
    this.onTap,
  });

  static const _orange = Color(0xFFD4A24C);

  Color _statusColor(String? status) {
    return switch (status) {
      'طلب جديد' => Colors.blueGrey,
      'قيد الدراسة' => Colors.orange,
      'قيد التدقيق' => Colors.blue,
      'قيد الصياغة' => Colors.teal,
      'قيد الطباعة' => Colors.purple,
      'مكتملة' => Colors.green,
      'ملغاة' => Colors.red,
      _ => Colors.blueGrey,
    };
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _statusColor(consultation.status);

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
                    Icons.support_agent_outlined,
                    color: _orange,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      consultation.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ),
                  if (consultation.status != null)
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
                        consultation.status!,
                        style: TextStyle(
                          fontSize: 11,
                          color: statusColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
              if (consultation.type != null) ...[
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
                      consultation.type!,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    if (consultation.stage != null) ...[
                      const SizedBox(width: 12),
                      const Icon(Icons.timeline, size: 13, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(
                        consultation.stage!,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
              if (consultation.consultationDate != null) ...[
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
                      consultation.consultationDate!,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ],
              if (consultation.totalCost != null ||
                  consultation.paymentStatus != null) ...[
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.payments_outlined,
                      size: 13,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      [
                        if (consultation.totalCost != null)
                          '${consultation.totalCost} ر.ي',
                        if (consultation.paymentStatus != null)
                          consultation.paymentStatus,
                      ].join(' | '),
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
