import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/auth/presentation/cubits/verfy%20email/verfy_email_cubit.dart';
import 'package:flutter_application_1/features/auth/presentation/views/sign_in_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'package:otp_pin_field/otp_pin_field.dart';

import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/utils/show_err_dialog.dart';

class VerfCodeViewBody extends StatefulWidget {
  const VerfCodeViewBody({super.key, required this.email});
  final String email;

  @override
  State<VerfCodeViewBody> createState() => _VerfCodeViewBodyState();
}

class _VerfCodeViewBodyState extends State<VerfCodeViewBody> {
  String code = "";
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const SizedBox(height: 20),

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
          child: BlocConsumer<VerfyEmailCubit, VerfyEmailState>(
            listener: (context, state) {
              if (state is VerfyEmailFailure) {
                showerrorDialog(
                  context: context,
                  title: "حدث خطأ ما",
                  description: state.message,
                );
              } else if (state is VerfyEmailSucces) {
                Navigator.pushReplacementNamed(context, SignInView.routename);
              }
            },
            builder: (context, state) => ElevatedButton(
              onPressed: () {
                code.length < 6
                    ? null
                    : context.read<VerfyEmailCubit>().verfyEmail(
                        email: widget.email,
                        code: code,
                      );
              },
              child: state is VerfyEmailLoading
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
