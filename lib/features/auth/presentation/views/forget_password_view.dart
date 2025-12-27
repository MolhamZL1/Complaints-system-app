import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/services/get_it_service.dart';
import 'package:flutter_application_1/features/auth/domain/repo/auth_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubits/forget password/forget_password_cubit.dart';
import 'widgets/forget_password_view_body.dart';

class ForgetPasswordView extends StatelessWidget {
  const ForgetPasswordView({super.key});
  static const routename = "forget_password";
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ForgetPasswordCubit(getIt.get<AuthRepo>()),
      child: Scaffold(
        appBar: AppBar(title: const Text('استعادة كلمة المرور')),
        body: ForgetPasswordViewBody(),
      ),
    );
  }
}
