import 'package:flutter/material.dart';

class NotficationsViewBody extends StatelessWidget {
  const NotficationsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 10,
      itemBuilder: (context, index) {
        return NotificationCard(
          title: 'عنوان الإشعار $index',
          body:
              'هذا هو محتوى الإشعار رقم $index. يحتوي على بعض التفاصيل المهمة للمستخدم.',
          timeLabel: '2025/12/14 10:20',
          type: NotificationType.info,
          isRead: index % 2 == 0,
          onTap: () {
            // تعامل مع النقر على الإشعار
          },
          onDismiss: () {
            // تعامل مع إغلاق الإشعار
          },
        );
      },
    );
  }
}

class NotificationCard extends StatelessWidget {
  final String title;
  final String body;
  final String timeLabel; // مثال: 2025/12/14 10:20
  final NotificationType type;
  final bool isRead;
  final VoidCallback? onTap;
  final VoidCallback? onDismiss;

  const NotificationCard({
    super.key,
    required this.title,
    required this.body,
    required this.timeLabel,
    this.type = NotificationType.info,
    this.isRead = false,
    this.onTap,
    this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final color = _colorForType(type, context);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 6),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.shade200),
              color: isRead ? Colors.white : color.withOpacity(0.06),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // indicator
                Container(
                  width: 10,
                  height: 10,
                  margin: const EdgeInsets.only(top: 6),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isRead ? Colors.grey.shade400 : color,
                  ),
                ),
                const SizedBox(width: 10),

                // content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Icon(_iconForType(type), size: 18, color: color),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              title,
                              style: textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            timeLabel,
                            style: textTheme.bodySmall?.copyWith(
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        body,
                        style: textTheme.bodySmall?.copyWith(
                          color: Colors.grey.shade700,
                          height: 1.35,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.right,
                      ),
                      if (onDismiss != null) ...[
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: TextButton.icon(
                            onPressed: onDismiss,
                            icon: const Icon(Icons.close, size: 18),
                            label: const Text('إغلاق'),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Color _colorForType(NotificationType type, BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    switch (type) {
      case NotificationType.success:
        return Colors.green;
      case NotificationType.warning:
        return Colors.orange;
      case NotificationType.error:
        return Colors.red;
      case NotificationType.info:
      default:
        return cs.primary;
    }
  }

  static IconData _iconForType(NotificationType type) {
    switch (type) {
      case NotificationType.success:
        return Icons.check_circle_rounded;
      case NotificationType.warning:
        return Icons.warning_amber_rounded;
      case NotificationType.error:
        return Icons.error_rounded;
      case NotificationType.info:
      default:
        return Icons.notifications_rounded;
    }
  }
}

enum NotificationType { info, success, warning, error }
