import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/complains/domain/entities/complain_details_entity.dart';
import 'package:flutter_application_1/features/complains/domain/entities/complaint_entity.dart';
import 'package:flutter_application_1/features/complains/presentation/views/add_complaint_view.dart';
import 'package:flutter_application_1/features/complains/presentation/views/complains_details_view.dart';

import '../../features/auth/presentation/views/check_code_reset_password.dart';
import '../../features/auth/presentation/views/forget_password_view.dart';
import '../../features/auth/presentation/views/reset_password_view.dart';
import '../../features/auth/presentation/views/sign_in_view.dart';
import '../../features/auth/presentation/views/sign_up_view.dart';
import '../../features/auth/presentation/views/verf_code_view.dart';
import '../../features/complains/presentation/views/edit_complaint_view.dart';
import '../../features/main/presntation/views/main_view.dart';
import '../../features/settings/presentation/view/about_us_view.dart';
import '../../features/settings/presentation/view/help_view.dart';
import '../../features/settings/presentation/view/profile_view.dart';
import '../../features/splash/presentaion/views/splash_view.dart';

Route<dynamic>? onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case SplashView.routename:
      return MaterialPageRoute(builder: (_) => const SplashView());
    case SignInView.routename:
      return MaterialPageRoute(builder: (_) => const SignInView());
    case SignUpView.routename:
      return MaterialPageRoute(builder: (_) => const SignUpView());
    case VerfCodeView.routename:
      return MaterialPageRoute(
        builder: (_) {
          final String email = settings.arguments as String;
          return VerfCodeView(email: email);
        },
      );
    case ForgetPasswordView.routename:
      return MaterialPageRoute(builder: (_) => const ForgetPasswordView());
    case CheckCodeResetPasswordView.routename:
      return MaterialPageRoute(
        builder: (_) {
          final String email = settings.arguments as String;
          return CheckCodeResetPasswordView(email: email);
        },
      );
    case ResetPasswordView.routename:
      return MaterialPageRoute(
        builder: (_) {
          final String email = settings.arguments as String;
          return ResetPasswordView(email: email);
        },
      );
    case MainView.routename:
      return MaterialPageRoute(builder: (_) => const MainView());
    case AddComplaintView.routeName:
      return MaterialPageRoute(builder: (_) => const AddComplaintView());
    case EditComplaintView.routeName:
      return MaterialPageRoute(
        builder: (_) {
          final ComplaintDetailsEntity complaintEntity =
              settings.arguments as ComplaintDetailsEntity;
          return EditComplaintView(complaintEntity: complaintEntity);
        },
      );
    case ComplaintDetailsView.routeName:
      return MaterialPageRoute(
        builder: (_) {
          final int id = settings.arguments as int;

          return ComplaintDetailsView(id: id);
        },
      );
    case HelpPage.routename:
      return MaterialPageRoute(builder: (_) => const HelpPage());
    case AboutUsView.routename:
      return MaterialPageRoute(builder: (_) => const AboutUsView());
    case ProfileView.routename:
      return MaterialPageRoute(builder: (_) => const ProfileView());

    default:
      return MaterialPageRoute(builder: (context) => Scaffold());
  }
}
