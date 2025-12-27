import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/auth/domain/repo/auth_repo.dart';
import 'package:flutter_application_1/features/auth/presentation/views/widgets/ResetPasswordViewBody.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/get_it_service.dart';
import '../cubits/reset password/reset_password_cubit.dart';

class ResetPasswordView extends StatelessWidget {
  const ResetPasswordView({super.key, required this.email});
  static const routename = "reset_password";
  final String email;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ResetPasswordCubit(getIt.get<AuthRepo>()),
      child: Scaffold(
        appBar: AppBar(title: Text("تعيين كلمة مرور جديدة")),
        body: ResetPasswordViewBody(email: email),
      ),
    );
  }
}
