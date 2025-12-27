import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

class AttachmentsSection extends StatelessWidget {
  final List<PlatformFile> attachments;
  final VoidCallback onAddPressed;
  final void Function(PlatformFile file) onRemovePressed;

  const AttachmentsSection({
    super.key,
    required this.attachments,
    required this.onAddPressed,
    required this.onRemovePressed,
  });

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
              'المرفقات (اختياري)',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'يمكنك إرفاق صور، فيديوهات أو ملفات توضح المشكلة بشكل أفضل.',
              style: textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: onAddPressed,
              icon: const Icon(Icons.attach_file),
              label: const Text('إضافة مرفق'),
            ),
            if (attachments.isNotEmpty) ...[
              const SizedBox(height: 12),
              _AttachmentsList(
                attachments: attachments,
                onRemovePressed: onRemovePressed,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _AttachmentsList extends StatelessWidget {
  final List<PlatformFile> attachments;
  final void Function(PlatformFile file) onRemovePressed;

  const _AttachmentsList({
    required this.attachments,
    required this.onRemovePressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: attachments.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final file = attachments[index];

          return _AttachmentItem(
            key: ValueKey(file.identifier ?? '${file.name}-${file.size}'),
            file: file,
            onRemove: onRemovePressed,
          );
        },
      ),
    );
  }
}

class _AttachmentItem extends StatefulWidget {
  final PlatformFile file;
  final void Function(PlatformFile file) onRemove;

  const _AttachmentItem({
    super.key,
    required this.file,
    required this.onRemove,
  });

  @override
  State<_AttachmentItem> createState() => _AttachmentItemState();
}

class _AttachmentItemState extends State<_AttachmentItem> {
  bool _isRemoving = false;

  bool _isImage(PlatformFile file) {
    final ext = (file.extension ?? '').toLowerCase();
    return ['jpg', 'jpeg', 'png', 'gif', 'webp', 'heic'].contains(ext);
  }

  bool _isVideo(PlatformFile file) {
    final ext = (file.extension ?? '').toLowerCase();
    return ['mp4', 'mov', 'avi', 'mkv', 'webm'].contains(ext);
  }

  void _handleRemove() {
    if (_isRemoving) return;

    setState(() {
      _isRemoving = true;
    });

    Future.delayed(const Duration(milliseconds: 250), () {
      widget.onRemove(widget.file);
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final file = widget.file;

    final isImage = _isImage(file);
    final isVideo = _isVideo(file);

    IconData icon;
    if (isImage) {
      icon = Icons.image;
    } else if (isVideo) {
      icon = Icons.videocam;
    } else {
      icon = Icons.insert_drive_file_outlined;
    }

    return AnimatedSize(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      child: _isRemoving
          ? const SizedBox.shrink()
          : Stack(
              children: [
                Container(
                  width: 120,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Theme.of(
                      context,
                    ).colorScheme.primary.withOpacity(0.06),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(icon),
                      const SizedBox(height: 4),
                      Text(
                        file.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: textTheme.labelSmall,
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  child: InkWell(
                    onTap: _handleRemove,
                    child: Container(
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.black54,
                      ),
                      padding: const EdgeInsets.all(2),
                      child: const Icon(
                        Icons.close,
                        size: 14,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
