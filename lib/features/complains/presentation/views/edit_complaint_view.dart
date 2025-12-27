import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/complains/domain/entities/complain_details_entity.dart';
import 'package:flutter_application_1/features/complains/presentation/cubits/edit%20complain/edit_complain_cubit.dart';
import 'package:flutter_application_1/features/complains/presentation/views/widgets/edit_complain_view_body.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/get_it_service.dart';
import '../../domain/repo/complains_repo.dart';
import '../../domain/repo/departments_repo.dart';
import '../../domain/repo/goverments_repo.dart';
import '../cubits/get departments/get_departments_cubit.dart';
import '../cubits/get goverments/get_goverments_cubit.dart';

class EditComplaintView extends StatelessWidget {
  const EditComplaintView({super.key, required this.complaintEntity});
  static const String routeName = '/EditComplaintView';
  final ComplaintDetailsEntity complaintEntity;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => EditComplainCubit(getIt.get<ComplainsRepo>()),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: const Text('تعديل الشكوى'),
          leading: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: Icon(Icons.close),
          ),
        ),
        body: EditComplaintViewBody(complaint: complaintEntity),
      ),
    );
  }
}
