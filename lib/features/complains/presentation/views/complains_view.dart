import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/get_it_service.dart';
import '../../domain/repo/complains_repo.dart';
import '../cubits/get complaints/get_complaints_cubit.dart';
import 'widgets/complains_view_body.dart';

class ComplainsView extends StatelessWidget {
  const ComplainsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          GetComplaintsCubit(getIt.get<ComplainsRepo>())
            ..getComplaints(isFirstLoad: true),
      child: const ComplainsViewBody(),
    );
  }
}
