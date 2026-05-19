import 'package:flutter/material.dart';
import '../../domain/entities/authorization.dart';

class AuthorizationCard extends StatelessWidget {
  final Authorization authorization;
  final VoidCallback? onTap;

  const AuthorizationCard({super.key, required this.authorization, this.onTap});

  static const _orange = Color(0xFFD4A24C);

  @override
  Widget build(BuildContext context) {
    final numbers = authorization.authorizationNumbers;
    final displayNo =
        numbers.isNotEmpty
            ? numbers.first['authorization_no'] ?? authorization.authorizationNo
            : authorization.authorizationNo;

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
                    Icons.assignment_outlined,
                    color: _orange,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      authorization.companyName ?? 'توكيل',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ),
                  if (authorization.type != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: _orange.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: _orange, width: 0.8),
                      ),
                      child: Text(
                        authorization.type!,
                        style: const TextStyle(
                          fontSize: 11,
                          color: _orange,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
              if (displayNo != null) ...[
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.tag, size: 13, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(
                      'رقم التوكيل: $displayNo',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ],
              if (authorization.endDate != null) ...[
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
                      'ينتهي: ${authorization.endDate}',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ],
              if (authorization.attachments.isNotEmpty) ...[
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.attach_file, size: 13, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(
                      '${authorization.attachments.length} مرفق',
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
