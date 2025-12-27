import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/utils/showsuccessDialog.dart';
import 'package:flutter_application_1/features/complains/presentation/views/add_complaint_view.dart';

class NewComplaintBanner extends StatelessWidget {
  const NewComplaintBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: colorScheme.primary.withOpacity(0.08),
              child: Icon(Icons.edit_document, color: colorScheme.primary),
            ),
            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'تقديم شكوى جديدة',
                    textAlign: TextAlign.right,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'أبلغ عن مشكلة متعلقة بالخدمات الحكومية مع تفاصيل واضحة ومرفقات.',
                    textAlign: TextAlign.right,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        final referenceCode =
                            await Navigator.pushNamed(
                                  context,
                                  AddComplaintView.routeName,
                                )
                                as String?;

                        if (!context.mounted) return;

                        if (referenceCode != null) {
                          showsuccessDialog(
                            context: context,
                            title: "تم إرسال شكواك بنجاح",
                            description:
                                "تم استلام شكواك بنجاح وسيتم تحويلها إلى الجهة المختصة لمراجعتها.\n"
                                "يرجى الاحتفاظ برقم الشكوى لتتمكّن من متابعتها لاحقاً.\n\n"
                                "رقم الشكوى: $referenceCode",
                          );
                        }
                      },

                      icon: const Icon(Icons.add),
                      label: const Text('شكوى جديدة'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
