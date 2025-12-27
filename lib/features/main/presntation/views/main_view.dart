import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/complains/presentation/views/complains_view.dart';
import 'package:flutter_application_1/features/notfications/presentation/views/notfications_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/app_images.dart';
import '../../../../core/utils/showsuccessDialog.dart';
import '../../../complains/presentation/views/add_complaint_view.dart';
import '../../../home/presentation/views/home_view.dart';
import '../../../settings/presentation/view/settings_view.dart';
import '../cubits/nav_bar/nav_bar_cubit.dart';
import 'widgets/CustomNavBar.dart';

class MainView extends StatelessWidget {
  const MainView({super.key, this.currentIndex = 0});
  static const routename = "main";
  final int currentIndex;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NavBarCubit(currentIndex: currentIndex),
      child: BlocBuilder<NavBarCubit, int>(
        builder: (context, state) {
          return Scaffold(
            floatingActionButton: FloatingActionButton(
              onPressed: () async {
                final referenceCode =
                    await Navigator.pushNamed(
                          context,
                          AddComplaintView.routeName,
                        )
                        as String?;

                if (!context.mounted) return;

                if (referenceCode != null) {
                  showsuccessDialog(
                    context: context,
                    title: "تم إرسال شكواك بنجاح",
                    description:
                        "تم استلام شكواك بنجاح وسيتم تحويلها إلى الجهة المختصة لمراجعتها.\n"
                        "يرجى الاحتفاظ برقم الشكوى لتتمكّن من متابعتها لاحقاً.\n\n"
                        "رقم الشكوى: $referenceCode",
                  );
                }
              },
              child: const Icon(Icons.add),
            ),
            appBar: AppBar(
              title: context.watch<NavBarCubit>().currentIndex == 0
                  ? Image.asset(
                      Theme.of(context).brightness == Brightness.dark
                          ? AppImages.imagesSyrianHorizontalOffWhite
                          : AppImages.imagesSyrianHorizontalDarkGreen,
                      scale: 4,
                    )
                  : Text(
                      ["الرئيسية", "الشكاوي", "الإشعارات", "الإعدادات"][context
                          .watch<NavBarCubit>()
                          .currentIndex],
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
            bottomNavigationBar: CustomNavBar(),
            body: [
              HomeView(),
              ComplainsView(),
              NotficationsView(),
              SettingsView(),
            ][state],
          );
        },
      ),
    );
  }
}
