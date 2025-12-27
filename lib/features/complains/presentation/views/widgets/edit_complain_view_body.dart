import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/complains/presentation/cubits/edit%20complain/edit_complain_cubit.dart';
import 'package:flutter_application_1/features/main/presntation/views/main_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:loading_indicator/loading_indicator.dart';

import 'AttachmentsSection.dart';
import 'BasicInfoSection.dart';
import 'DetailsSection.dart';

import '../../../../../core/utils/show_err_dialog.dart';

// عدّل النوع حسب الـ entity اللي عندك (ComplaintDetailsEntity مثلاً)
class EditComplaintViewBody extends StatefulWidget {
  final dynamic complaint; // حط نوعك الحقيقي بدل dynamic

  const EditComplaintViewBody({super.key, required this.complaint});

  @override
  State<EditComplaintViewBody> createState() => _EditComplaintViewBodyState();
}

class _EditComplaintViewBodyState extends State<EditComplaintViewBody> {
  final _formKey = GlobalKey<FormBuilderState>();
  final List<PlatformFile> _attachments = [];

  Future<void> _pickAttachments() async {
    final result = await FilePicker.platform.pickFiles(allowMultiple: true);

    if (result != null) {
      setState(() {
        _attachments.addAll(result.files);
      });
    }
  }

  void _removeAttachment(PlatformFile file) {
    setState(() => _attachments.remove(file));
  }

  Future<void> _onSubmit() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    final formData = _formKey.currentState!.value;

    context.read<EditComplainCubit>().edit(
      id: widget.complaint.id,
      title: formData['title'],
      description: formData['description'],
      location: formData['location'],
      attachments: _attachments,
    );
  }

  @override
  Widget build(BuildContext context) {
    return FormBuilder(
      key: _formKey,

      // ✅ تعبئة القيم الحالية داخل الفورم
      // نفس أسماء الحقول الموجودة عندك بالـ sections
      initialValue: {
        'title': widget.complaint.title ?? '',
        'description': widget.complaint.description ?? '',
        'location': widget.complaint.location ?? '',
      },

      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ✅ نفس UI تبع الإضافة
            // ملاحظة: BasicInfoSection عندك فيه governorate/department
            // (والـ backend ما بيسمح بتعديلهم) – فلو ما بدك يظهروا احذف BasicInfoSection
            BasicInfoSection(isEdit: true),
            const SizedBox(height: 16),

            DetailsSection(),
            const SizedBox(height: 16),

            AttachmentsSection(
              attachments: _attachments,
              onAddPressed: _pickAttachments,
              onRemovePressed: _removeAttachment,
            ),

            const SizedBox(height: 24),

            _EditSubmitSection(onSubmit: _onSubmit),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _EditSubmitSection extends StatelessWidget {
  final VoidCallback onSubmit;

  const _EditSubmitSection({required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          width: 200,
          child: BlocConsumer<EditComplainCubit, EditComplainState>(
            listener: (context, state) {
              if (state is EditComplainFailure) {
                showerrorDialog(
                  context: context,
                  title: "فشل تعديل الشكوى",
                  description: state.errorMessage,
                );
              }
              if (state is EditComplainSuccess) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  MainView.routename,
                  (route) => false,
                );
              }
            },
            builder: (context, state) {
              final loading = state is EditComplainLoading;

              return AbsorbPointer(
                absorbing: loading,
                child: ElevatedButton(
                  onPressed: onSubmit,
                  child: loading
                      ? SizedBox(
                          width: 25,
                          child: LoadingIndicator(
                            indicatorType: Indicator.ballPulse,
                            colors: [Colors.white],
                            strokeWidth: 2,
                          ),
                        )
                      : const Text('حفظ التعديل'),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'سيتم تحديث بيانات الشكوى وإرسال المرفقات الجديدة إن وجدت.',
          textAlign: TextAlign.right,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
