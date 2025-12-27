import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/auth/presentation/cubits/check%20code%20reset%20password/check_code_reset_password_cubit.dart';
import 'package:flutter_application_1/features/auth/presentation/views/reset_password_view.dart';
import 'package:flutter_application_1/features/auth/presentation/views/widgets/AuthImage.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'package:otp_pin_field/otp_pin_field.dart';

import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/utils/show_err_dialog.dart';

class CheckCodeResetPasswordViewBody extends StatefulWidget {
  const CheckCodeResetPasswordViewBody({super.key, required this.email});
  final String email;

  @override
  State<CheckCodeResetPasswordViewBody> createState() =>
      _CheckCodeResetPasswordViewBodyState();
}

class _CheckCodeResetPasswordViewBodyState
    extends State<CheckCodeResetPasswordViewBody> {
  String code = '';
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const SizedBox(height: 20),
        AuthImage(),
        SizedBox(height: 20),

        const Text(
          'ادخل كود التحقق',
          style: AppTextStyles.headlineSmall,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 10),
        Text(
          'لقد تم ارسال كود التحقق الى الايميل الخاص بك',
          style: AppTextStyles.bodyMedium,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 64),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: OtpPinField(
              maxLength: 6,
              onSubmit: (text) {
                code = text;
              },
              onChange: (text) {
                code = text;
              },
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child:
              BlocConsumer<
                CheckCodeResetPasswordCubit,
                CheckCodeResetPasswordState
              >(
                listener: (context, state) {
                  if (state is CheckCodeResetPasswordFailure) {
                    showerrorDialog(
                      context: context,
                      title: "حدث خطأ ما",
                      description: state.errorMessage,
                    );
                  } else if (state is CheckCodeResetPasswordSuccess) {
                    Navigator.pushReplacementNamed(
                      context,
                      ResetPasswordView.routename,
                    );
                  }
                },
                builder: (context, state) => ElevatedButton(
                  onPressed: () {
                    code.length < 6
                        ? null
                        : context
                              .read<CheckCodeResetPasswordCubit>()
                              .checkCodeResetPassword(
                                email: widget.email,
                                code: code,
                              );
                  },
                  child: state is CheckCodeResetPasswordLoading
                      ? SizedBox(
                          width: 25,
                          child: LoadingIndicator(
                            indicatorType: Indicator.ballPulse,
                            colors: [Colors.white],
                            strokeWidth: 2,
                          ),
                        )
                      : const Text(' إرسال'),
                ),
              ),
        ),
      ],
    );
  }
}
