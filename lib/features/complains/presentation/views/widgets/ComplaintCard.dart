import 'package:flutter/material.dart';

import '../../../domain/entities/complaint_entity.dart';
import '../complains_details_view.dart';

class ComplaintCard extends StatelessWidget {
  final ComplaintEntity complaint;

  const ComplaintCard({super.key, required this.complaint});

  String _statusLabel(String status) {
    final s = status.toLowerCase();
    switch (s) {
      case 'new':
        return 'جديدة';
      case 'in_progress':
        return 'قيد المعالجة';
      case 'resolved':
        return 'منجزة';
      case 'rejected':
        return 'مرفوضة';
      case 'needs_update':
        return 'يحتاج لتحديث';
      default:
        return status;
    }
  }

  Color _statusColor(BuildContext context, String status) {
    final s = status.toLowerCase();
    switch (s) {
      case 'new':
        return Theme.of(context).colorScheme.primary;
      case 'in_progress':
        return Colors.orange;
      case 'resolved':
      case 'done':
        return Colors.green;
      case 'rejected':
        return Colors.red;
      case 'needs_update':
        return Theme.of(context).colorScheme.secondary;
      default:
        return Theme.of(context).colorScheme.secondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusLabel = _statusLabel(complaint.status);
    final statusColor = _statusColor(context, complaint.status);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(
            context,
            ComplaintDetailsView.routeName,
            arguments: complaint.id,
          );
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      complaint.title,
                      textAlign: TextAlign.right,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(99),
                      color: statusColor.withOpacity(0.1),
                    ),
                    child: Text(
                      statusLabel,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: statusColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),

              Text(
                'رقم الشكوى: ${complaint.referenceNumber}',
                textAlign: TextAlign.right,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 4),

              Text(
                'الجهة: ${complaint.departmentEntity.name} - ${complaint.govermentEntity.name}',
                textAlign: TextAlign.right,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 4),

              Text(
                'الموقع: ${complaint.location}',
                textAlign: TextAlign.right,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
