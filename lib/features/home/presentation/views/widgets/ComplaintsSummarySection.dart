import 'package:flutter/material.dart';

import 'SectionTitle.dart';

class ComplaintsSummarySection extends StatelessWidget {
  const ComplaintsSummarySection({
    super.key,
    required this.newCount,
    required this.inProgressCount,
    required this.resolvedCount,
    required this.rejectedCount,
  });
  final int newCount;
  final int inProgressCount;
  final int resolvedCount;
  final int rejectedCount;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionTitle(title: 'ملخص حالتي'),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            SummaryStatCard(
              label: 'جديدة',
              count: newCount,
              statusColorKey: SummaryStatusColorKey.newStatus,
            ),
            SummaryStatCard(
              label: 'قيد المعالجة',
              count: inProgressCount,
              statusColorKey: SummaryStatusColorKey.inProgress,
            ),
            SummaryStatCard(
              label: 'منجزة',
              count: resolvedCount,
              statusColorKey: SummaryStatusColorKey.resolved,
            ),
            SummaryStatCard(
              label: 'مغلقة / مرفوضة',
              count: rejectedCount,
              statusColorKey: SummaryStatusColorKey.rejected,
            ),
          ],
        ),
      ],
    );
  }
}

enum SummaryStatusColorKey { newStatus, inProgress, resolved, rejected }

class SummaryStatCard extends StatelessWidget {
  final String label;
  final int count;
  final SummaryStatusColorKey statusColorKey;

  const SummaryStatCard({
    super.key,
    required this.label,
    required this.count,
    required this.statusColorKey,
  });

  Color _resolveColor(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    switch (statusColorKey) {
      case SummaryStatusColorKey.newStatus:
        return scheme.primary;
      case SummaryStatusColorKey.inProgress:
        return scheme.secondary;
      case SummaryStatusColorKey.resolved:
        return Colors.green.shade600;
      case SummaryStatusColorKey.rejected:
        return Colors.red.shade600;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _resolveColor(context);

    return SizedBox(
      width: (MediaQuery.of(context).size.width - 16 * 2 - 8) / 2,
      child: Card(
        elevation: 0,
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                label,
                textAlign: TextAlign.right,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: Colors.grey[700]),
              ),
              const SizedBox(height: 4),
              Text(
                '$count',
                textAlign: TextAlign.right,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
