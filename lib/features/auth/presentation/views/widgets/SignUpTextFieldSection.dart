import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

import '../../../../../core/functions/custom_validator.dart';
import '../../../../../core/theme/app_text_styles.dart';
import 'CustomPasswordTextField.dart';

class SignUpTextFieldSection extends StatelessWidget {
  const SignUpTextFieldSection({
    super.key,
    required GlobalKey<FormBuilderState> formKey,
  }) : _formKey = formKey;

  final GlobalKey<FormBuilderState> _formKey;

  @override
  Widget build(BuildContext context) {
    return FormBuilder(
      key: _formKey,
      autovalidateMode: AutovalidateMode.disabled,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'الاسم',
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          FormBuilderTextField(
            name: "name",
            decoration: const InputDecoration(label: Text('الاسم')),
            validator: CustomValidator.nameValidator,
            keyboardType: TextInputType.name,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.name],
          ),

          const SizedBox(height: 16),
          Text(
            ' رقم الهاتف',
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          FormBuilderTextField(
            name: "number",
            decoration: const InputDecoration(label: Text('رقم الهاتف')),
            keyboardType: TextInputType.phone,
            validator: CustomValidator.phoneValidator,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.telephoneNumber],
          ),

          const SizedBox(height: 16),
          Text(
            'البريد الالكتروني',
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          FormBuilderTextField(
            name: "email",
            decoration: const InputDecoration(label: Text('البريد الالكتروني')),
            keyboardType: TextInputType.emailAddress,
            validator: CustomValidator.emailValidator,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.email],
          ),

          const SizedBox(height: 16),
          Text(
            ' كلمة المرور',
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),

          CustomPasswordTextField(
            name: 'password',
            label: 'كلمة المرور',
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.newPassword],
          ),

          const SizedBox(height: 16),
          Text(
            'تأكيد كلمة المرور',
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),

          CustomPasswordTextField(
            name: 'password_confirmation',
            label: 'تأكيد كلمة المرور',
            isPasswordConfirm: true,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.password],
          ),
        ],
      ),
    );
  }
}
