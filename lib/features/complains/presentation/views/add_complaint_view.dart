import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/services/get_it_service.dart';
import 'package:flutter_application_1/features/complains/domain/repo/complains_repo.dart';
import 'package:flutter_application_1/features/complains/domain/repo/departments_repo.dart';
import 'package:flutter_application_1/features/complains/domain/repo/goverments_repo.dart';
import 'package:flutter_application_1/features/complains/presentation/cubits/add%20complaint/add_complaint_cubit.dart';
import 'package:flutter_application_1/features/complains/presentation/cubits/get%20departments/get_departments_cubit.dart';
import 'package:flutter_application_1/features/complains/presentation/cubits/get%20goverments/get_goverments_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'widgets/AddComplaintViewBody.dart';

class AddComplaintView extends StatelessWidget {
  const AddComplaintView({super.key});
  static const String routeName = '/AddComplaintView';
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => GetGovermentsCubit(getIt.get<GovermentsRepo>()),
        ),
        BlocProvider(
          create: (context) =>
              GetDepartmentsCubit(getIt.get<DepartmentsRepo>()),
        ),
        BlocProvider(
          create: (context) => AddComplaintCubit(getIt.get<ComplainsRepo>()),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(title: const Text('إضافة شكوى جديدة')),
        body: AddComplaintViewBody(),
      ),
    );
  }
}
