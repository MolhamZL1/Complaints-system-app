import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/complains/presentation/cubits/add%20complaint/add_complaint_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_indicator/loading_indicator.dart';

import '../../../../../core/utils/show_err_dialog.dart';

class SubmitSection extends StatelessWidget {
  final VoidCallback onSubmit;

  const SubmitSection({super.key, required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          width: 200,
          child: BlocConsumer<AddComplaintCubit, AddComplaintState>(
            listener: (context, state) {
              if (state is AddComplaintFailure) {
                showerrorDialog(
                  context: context,
                  title: "فشلت اضافة الشكوى",
                  description: state.errorMessage,
                );
              }
              if (state is AddComplaintSuccess) {
                Navigator.of(context).pop(state.refrenceCode);
              }
            },
            builder: (context, state) {
              return AbsorbPointer(
                absorbing: state is AddComplaintLoading,
                child: ElevatedButton(
                  onPressed: onSubmit,
                  child: state is AddComplaintLoading
                      ? SizedBox(
                          width: 25,
                          child: LoadingIndicator(
                            indicatorType: Indicator.ballPulse,
                            colors: [Colors.white],
                            strokeWidth: 2,
                          ),
                        )
                      : const Text('إرسال الشكوى'),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 8),
        Text(
          'سيتم إرسال شكواك إلى الجهة المختصة وستتلقى إشعاراً عند تغيير الحالة.',
          textAlign: TextAlign.right,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
