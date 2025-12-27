import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  final String userName;

  const HomeHeader({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'مرحباً، $userName',
          style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
          textAlign: TextAlign.right,
        ),
        const SizedBox(height: 4),
        Text(
          'يمكنك من هنا تقديم شكوى جديدة ومتابعة حالة شكاويك السابقة.',
          style: textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).hintColor,
          ),
          textAlign: TextAlign.right,
        ),
      ],
    );
  }
}
