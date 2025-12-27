import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/notfications/presentation/cubits/cubit/get_notf_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/get_it_service.dart';
import '../../domain/repo/notf_repo.dart';
import 'widgets/notfications_view_body.dart';

class NotficationsView extends StatelessWidget {
  const NotficationsView({super.key});
  static const routename = '/notfications';
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          GetNotfCubit(getIt.get<NotfRepo>())..getNotifications(),
      child: const NotficationsViewBody(),
    );
  }
}
