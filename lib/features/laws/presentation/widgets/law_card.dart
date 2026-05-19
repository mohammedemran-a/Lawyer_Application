import 'package:flutter/material.dart';
import '../../domain/entities/law.dart';

class LawCard extends StatelessWidget {
  final Law law;
  final VoidCallback? onTap;

  const LawCard({super.key, required this.law, this.onTap});

  static const _orange = Color(0xFFD4A24C);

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
                  const Icon(Icons.gavel_outlined, color: _orange, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      law.lawTitle,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (law.lawCategory != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: _orange.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: _orange,
                          width: 0.8,
                        ),
                      ),
                      child: Text(
                        law.lawCategory!,
                        style: const TextStyle(
                          fontSize: 11,
                          color: _orange,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              if (law.lawNumber != null)
                Text(
                  'رقم القانون: ${law.lawNumber}',
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),
              if (law.lawDescription != null) ...[
                const SizedBox(height: 8),
                Text(
                  law.lawDescription!,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (law.issueDate != null)
                    Text(
                      'تاريخ الإصدار: ${law.issueDate}',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),
                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 14,
                    color: Colors.grey,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
