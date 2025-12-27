import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/complains/presentation/views/widgets/departments_drop_down.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

import '../../../../../core/functions/custom_validator.dart';
import 'GovermentsDropDown.dart';

class BasicInfoSection extends StatelessWidget {
  const BasicInfoSection({super.key, required this.isEdit});
  final bool isEdit;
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
              'معلومات أساسية',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            FormBuilderTextField(
              name: 'title',
              decoration: const InputDecoration(
                labelText: 'عنوان الشكوى',
                hintText: 'مثال: انقطاع مياه في حي النصر',
              ),
              validator: CustomValidator.complaintTitleValidator,
            ),
            Visibility(
              visible: !isEdit,
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  GovermentsDropDown(),
                  const SizedBox(height: 12),
                  DepartmentsDropDown(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
