import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/utils/show_err_dialog.dart';
import 'package:flutter_application_1/core/widgets/CustomErrorMessage.dart';
import 'package:flutter_application_1/core/widgets/CustomLoading.dart';
import 'package:flutter_application_1/features/complains/domain/entities/complain_details_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/services/get_it_service.dart';
import '../../domain/repo/complains_repo.dart';
import '../cubits/get complains details/get_complains_details_cubit.dart';
import 'edit_complaint_view.dart';

class ComplaintDetailsView extends StatelessWidget {
  static const routeName = '/complains_details_view';

  const ComplaintDetailsView({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          GetComplainsDetailsCubit(getIt.get<ComplainsRepo>())
            ..getComplainsDetails(id),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('تفاصيل الشكوى'),
          actions: [
            Builder(
              builder: (innerContext) => IconButton(
                icon: const Icon(Icons.edit_outlined),
                onPressed: () {
                  final details = innerContext
                      .read<GetComplainsDetailsCubit>()
                      .complaintDetailsEntity;
                  if (details?.status.toLowerCase() == 'new' ||
                      details?.status.toLowerCase() == 'needs_update') {
                    Navigator.of(innerContext).pushNamed(
                      EditComplaintView.routeName,
                      arguments: details,
                    );
                  } else {
                    showerrorDialog(
                      context: innerContext,
                      title: "حدث خطأ",
                      description:
                          'لا يمكنك تعديل هذه الشكوى لانها قيد التعديل.',
                    );
                  }
                },
              ),
            ),
          ],
        ),
        body: BlocBuilder<GetComplainsDetailsCubit, GetComplainsDetailsState>(
          builder: (context, state) {
            if (state is GetComplainsDetailsLoading) {
              return CustomLoading();
            } else if (state is GetComplainsDetailsSuccess) {
              return ComplainDetailsViewBody(complaint: state.complaintDetails);
            } else if (state is GetComplainsDetailsError) {
              return CustomErrorMessage(message: state.message);
            } else {
              return SizedBox();
            }
          },
        ),
      ),
    );
  }
}

class ComplainDetailsViewBody extends StatelessWidget {
  const ComplainDetailsViewBody({super.key, required this.complaint});

  final ComplaintDetailsEntity complaint;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _HeaderSection(complaint: complaint),
          const SizedBox(height: 12),
          _MetaInfoSection(complaint: complaint),
          const SizedBox(height: 12),
          _DescriptionSection(description: complaint.description),
          const SizedBox(height: 12),
          _LocationSection(location: complaint.location),
          const SizedBox(height: 12),
          _StatusTimelineSection(logs: complaint.logs),
          const SizedBox(height: 12),
          complaint.attachments.isNotEmpty
              ? _AttachmentsSection(attachments: complaint.attachments)
              : SizedBox(),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _HeaderSection extends StatelessWidget {
  final ComplaintDetailsEntity complaint;

  const _HeaderSection({required this.complaint});

  String _statusLabel(String status) {
    final s = status.toLowerCase();
    if (s.contains('new')) return 'جديدة';
    if (s.contains('progress')) return 'قيد المعالجة';
    if (s.contains('resolved') || s.contains('done')) return 'منجزة';
    if (s.contains('rejected')) return 'مرفوضة';
    return status;
  }

  Color _statusColor(BuildContext context, String status) {
    final s = status.toLowerCase();
    if (s.contains('new')) return Theme.of(context).colorScheme.primary;
    if (s.contains('progress')) return Colors.orange;
    if (s.contains('resolved') || s.contains('done')) return Colors.green;
    if (s.contains('rejected')) return Colors.red;
    return Theme.of(context).colorScheme.secondary;
  }

  @override
  Widget build(BuildContext context) {
    final statusText = _statusLabel(complaint.status);
    final statusColor = _statusColor(context, complaint.status);

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
                      fontWeight: FontWeight.w700,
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
                    statusText,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: statusColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'رقم الشكوى: ${complaint.referenceNumber}',
              textAlign: TextAlign.right,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _MetaInfoSection extends StatelessWidget {
  final ComplaintDetailsEntity complaint;

  const _MetaInfoSection({required this.complaint});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'معلومات الجهة',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            _InfoRow(
              label: 'الجهة / الدائرة:',
              value: complaint.departmentEntity.name,
            ),
            const SizedBox(height: 4),
            _InfoRow(label: 'المحافظة:', value: complaint.govermentEntity.name),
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
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Text(
          label,
          style: textTheme.bodyMedium?.copyWith(color: Colors.grey[700]),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}

class _DescriptionSection extends StatelessWidget {
  final String description;

  const _DescriptionSection({required this.description});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'وصف الشكوى',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.right,
            ),
            const SizedBox(height: 8),
            Text(
              description,
              textAlign: TextAlign.right,
              style: textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}

class _LocationSection extends StatelessWidget {
  final String location;

  const _LocationSection({required this.location});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'موقع المشكلة',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.right,
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.location_on_outlined, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    location,
                    textAlign: TextAlign.right,
                    style: textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusTimelineSection extends StatelessWidget {
  final List<LogEntity> logs;

  const _StatusTimelineSection({required this.logs});

  String _statusText(String status) {
    switch (status) {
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

  IconData _iconForStatus(String status) {
    switch (status) {
      case 'new':
        return Icons.fiber_new_rounded;
      case 'in_progress':
        return Icons.sync_rounded;
      case 'resolved':
        return Icons.check_circle_rounded;
      case 'rejected':
        return Icons.cancel_rounded;
      case 'needs_update':
        return Icons.edit_note_rounded;
      default:
        return Icons.history_rounded;
    }
  }

  Color _colorForStatus(BuildContext context, String status) {
    final cs = Theme.of(context).colorScheme;
    switch (status) {
      case 'resolved':
        return Colors.green;
      case 'rejected':
        return Colors.red;
      case 'needs_update':
        return Colors.orange;
      case 'in_progress':
        return cs.primary;
      case 'new':
        return Colors.blueGrey;
      default:
        return cs.secondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    if (logs.isEmpty) {
      return Card(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'سجل الشكوى',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.right,
              ),
              const SizedBox(height: 8),
              Text(
                'لا يوجد سجلات لهذه الشكوى.',
                textAlign: TextAlign.right,
                style: textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
              ),
            ],
          ),
        ),
      );
    }

    // اختياري: الأحدث بالأعلى (إذا تاريخك بصيغة قابلة للمقارنة مثل ISO)
    final sorted = [...logs]..sort((a, b) => b.date.compareTo(a.date));

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'سجل الشكوى',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.right,
            ),
            const SizedBox(height: 12),
            Column(
              children: List.generate(sorted.length, (index) {
                final log = sorted[index];
                final isLast = index == sorted.length - 1;

                final title = _statusText(log.action);
                final icon = _iconForStatus(log.action);
                final color = _colorForStatus(context, log.action);

                final note = log.note.trim();
                final hasNote = note.isNotEmpty;

                return _LogTimelineTile(
                  title: title,
                  note: hasNote ? note : null,
                  dateLabel: log.date,
                  color: color,
                  icon: icon,
                  isLast: isLast,
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class _LogTimelineTile extends StatelessWidget {
  final String title;
  final String? note;
  final String dateLabel;
  final Color color;
  final IconData icon;
  final bool isLast;

  const _LogTimelineTile({
    required this.title,
    required this.dateLabel,
    required this.color,
    required this.icon,
    required this.isLast,
    this.note,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Marker + line
          Column(
            children: [
              Container(
                width: 28,
                alignment: Alignment.topCenter,
                child: Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.12),
                    shape: BoxShape.circle,
                    border: Border.all(color: color.withOpacity(0.6)),
                  ),
                  child: Icon(icon, size: 14, color: color),
                ),
              ),
              if (!isLast)
                Container(
                  width: 2,
                  height: 54,
                  margin: const EdgeInsets.only(top: 2),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.25),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 10),

          // Content card
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          dateLabel,
                          style: textTheme.bodySmall?.copyWith(
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    if (note != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        note!,
                        style: textTheme.bodySmall?.copyWith(
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AttachmentsSection extends StatelessWidget {
  final List<AttachmentEntity> attachments;

  const _AttachmentsSection({required this.attachments});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    final hasAttachments = attachments.isNotEmpty;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'المرفقات',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.right,
            ),
            const SizedBox(height: 8),

            if (!hasAttachments)
              Text(
                'لا يوجد مرفقات لهذه الشكوى.',
                textAlign: TextAlign.right,
                style: textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: attachments.length,
                separatorBuilder: (_, __) => const Divider(height: 12),
                itemBuilder: (context, index) {
                  final a = attachments[index];
                  final name = _fileNameFromUrl(a.url);
                  final isImage = _looksLikeImage(a.url);

                  return Directionality(
                    textDirection: TextDirection.rtl,
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(
                        backgroundColor: Colors.grey.shade100,
                        child: Icon(
                          isImage ? Icons.image_outlined : Icons.attach_file,
                          color: Colors.grey.shade700,
                        ),
                      ),
                      title: Text(
                        name.isEmpty ? 'مرفق رقم ${a.id}' : name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Text(
                        a.url,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodySmall?.copyWith(
                          color: Colors.grey[600],
                        ),
                      ),
                      trailing: const Icon(Icons.open_in_new),
                      onTap: () async {
                        if (isImage) {
                          await _openImagePreview(context, a.url);
                        } else {
                          await _openUrl(context, a.url);
                        }
                      },
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  static String _fileNameFromUrl(String url) {
    try {
      final uri = Uri.parse(url);
      final segment = uri.pathSegments.isNotEmpty ? uri.pathSegments.last : '';
      return segment;
    } catch (_) {
      return '';
    }
  }

  static bool _looksLikeImage(String url) {
    final u = url.toLowerCase();
    return u.endsWith('.png') ||
        u.endsWith('.jpg') ||
        u.endsWith('.jpeg') ||
        u.endsWith('.webp') ||
        u.endsWith('.gif');
  }

  static Future<void> _openUrl(BuildContext context, String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) {
      showerrorDialog(
        context: context,
        title: "حدث خطأ",
        description: 'الرابط غير صالح.',
      );
      return;
    }

    final ok = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication, // يفتح بالمتصفح/تطبيق خارجي
    );

    if (!ok && context.mounted) {
      showerrorDialog(
        context: context,
        title: "حدث خطأ",
        description: 'تعذر فتح المرفق.',
      );
    }
  }

  static Future<void> _openImagePreview(
    BuildContext context,
    String url,
  ) async {
    final uri = Uri.tryParse(url);
    if (uri == null) {
      showerrorDialog(
        context: context,
        title: "حدث خطأ",
        description: 'الرابط غير صالح.',
      );
      return;
    }

    await showDialog<void>(
      context: context,
      builder: (_) => Dialog(
        insetPadding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            Flexible(
              child: InteractiveViewer(
                child: Image.network(
                  url,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('تعذر تحميل الصورة.'),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: TextButton.icon(
                onPressed: () => _openUrl(context, url), // فتحها خارجيًا كمان
                icon: const Icon(Icons.open_in_new),
                label: const Text('فتح خارجيًا'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
