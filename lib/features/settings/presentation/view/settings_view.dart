import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/get_it_service.dart';
import '../../../../core/utils/show_err_dialog.dart';
import '../../../auth/domain/repo/auth_repo.dart';
import '../../../auth/presentation/views/sign_in_view.dart';
import '../cubits/sign out/sign_out_cubit.dart';
import 'widgets/settings_view_body.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignOutCubit(getIt.get<AuthRepo>()),
      child: BlocListener<SignOutCubit, SignOutState>(
        listener: (context, state) {
          if (state is SignOutSuccess) {
            Navigator.pushReplacementNamed(context, SignInView.routename);
          } else if (state is SignOutError) {
            showerrorDialog(
              context: context,
              title: "فشل تسجيل الخروج",
              description: "حدث خطأ ما الرجاء إعادة المحاولة",
            );
          }
        },
        child: const SettingsViewBody(),
      ),
    );
  }
}
