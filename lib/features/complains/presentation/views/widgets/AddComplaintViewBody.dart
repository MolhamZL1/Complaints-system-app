import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/complains/domain/entities/add_complaint_entity.dart';
import 'package:flutter_application_1/features/complains/presentation/cubits/add%20complaint/add_complaint_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

import 'AttachmentsSection.dart';
import 'BasicInfoSection.dart';
import 'DetailsSection.dart';
import 'SubmitSection.dart';

class AddComplaintViewBody extends StatefulWidget {
  const AddComplaintViewBody({super.key});

  @override
  State<AddComplaintViewBody> createState() => _AddComplaintViewBodyState();
}

class _AddComplaintViewBodyState extends State<AddComplaintViewBody> {
  final _formKey = GlobalKey<FormBuilderState>();
  final List<PlatformFile> _attachments = [];

  Future<void> _onSubmit() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();
    final formData = _formKey.currentState!.value;
    AddComplaintEntity addComplaintEntity = AddComplaintEntity(
      title: formData['title'],
      govermentId: formData['governorate_id'],
      departmentId: formData['department_id'],
      description: formData['description'],
      location: formData['location'],
      attachments: _attachments,
    );

    context.read<AddComplaintCubit>().addComplaint(
      addComplaintEntity: addComplaintEntity,
    );
  }

  Future<void> _pickAttachments() async {
    final result = await FilePicker.platform.pickFiles(allowMultiple: true);

    if (result != null) {
      setState(() {
        _attachments.addAll(result.files);
      });
    }
  }

  void _removeAttachment(file) {
    setState(() => _attachments.remove(file));
  }

  @override
  Widget build(BuildContext context) {
    return FormBuilder(
      key: _formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            BasicInfoSection(isEdit: false),
            const SizedBox(height: 16),
            DetailsSection(),
            const SizedBox(height: 16),
            AttachmentsSection(
              attachments: _attachments,
              onAddPressed: _pickAttachments,
              onRemovePressed: _removeAttachment,
            ),
            const SizedBox(height: 24),
            SubmitSection(onSubmit: _onSubmit),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
