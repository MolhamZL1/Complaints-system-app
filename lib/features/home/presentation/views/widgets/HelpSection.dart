import 'package:flutter/material.dart';

import 'SectionTitle.dart';

class HelpSection extends StatelessWidget {
  const HelpSection({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionTitle(title: 'إرشادات مهمة'),
        const SizedBox(height: 8),
        Card(
          elevation: 0,
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'لضمان معالجة شكواك بأسرع وقت:',
                  style: textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                _HelpBullet(
                  text:
                      'اكتب وصفاً واضحاً يتضمن المكان، الوقت، وطبيعة المشكلة بدقة.',
                ),
                _HelpBullet(text: 'أرفق صوراً أو مستندات تدعم شكواك إن وُجدت.'),
                _HelpBullet(
                  text: 'تابع حالة الشكوى من صفحة "شكاواي" أو من الإشعارات.',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _HelpBullet extends StatelessWidget {
  final String text;

  const _HelpBullet({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('•  '),
          Expanded(child: Text(text, textAlign: TextAlign.right)),
        ],
      ),
    );
  }
}
