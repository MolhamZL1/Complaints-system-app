import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/functions/custom_validator.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class DetailsSection extends StatelessWidget {
  const DetailsSection({super.key});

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
              'تفاصيل الشكوى',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.right,
            ),
            const SizedBox(height: 12),
            FormBuilderTextField(
              name: 'description',
              textAlign: TextAlign.right,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'وصف الشكوى',
                hintText: 'اشرح المشكلة مع ذكر كل التفاصيل المهمة…',
              ),
              validator: CustomValidator.complaintDescriptionValidator,
            ),
            const SizedBox(height: 12),
            FormBuilderTextField(
              name: "location",
              textAlign: TextAlign.right,
              decoration: InputDecoration(
                labelText: 'الموقع',
                hintText: 'مثال: حي النصر – شارع المدارس – قرب الجامع…',
              ),
              validator: CustomValidator.complaintLocationValidator,
            ),
          ],
        ),
      ),
    );
  }
}
