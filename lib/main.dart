import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/services/fcm_notifications_service.dart';
import 'package:flutter_application_1/core/services/token_storage.dart';
import 'package:flutter_application_1/features/splash/presentaion/views/splash_view.dart';
import 'package:flutter_application_1/generated/l10n.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

import 'core/routing/routing.dart';
import 'core/services/get_it_service.dart';
import 'core/services/local_notfication_service.dart';
import 'core/theme/App_themes.dart';
import 'features/settings/presentation/cubits/language/language_cubit.dart';
import 'features/settings/presentation/cubits/theme/theme_cubit.dart';
import 'firebase_options.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  LocalNotificationService localNotiService = LocalNotificationService();
  await localNotiService.initNotification();
  FCMNotificationsService fcmService = FCMNotificationsService();
  await fcmService.initPushNotifications();
  setupSingltonGetIt();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ThemeCubit()),
        BlocProvider(create: (context) => LanguageCubit()),
      ],
      child: ComplaintsApp(),
    ),
  );
}

class ComplaintsApp extends StatelessWidget {
  const ComplaintsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: context.watch<ThemeCubit>().state,
      onGenerateRoute: onGenerateRoute,
      initialRoute: SplashView.routename,
      navigatorKey: navigatorKey,
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        FormBuilderLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      locale: context.watch<LanguageCubit>().state,
    );
  }
}
