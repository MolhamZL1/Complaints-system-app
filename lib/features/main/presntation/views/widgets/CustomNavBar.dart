import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubits/nav_bar/nav_bar_cubit.dart';

class CustomNavBar extends StatelessWidget {
  const CustomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: context.watch<NavBarCubit>().currentIndex,
      onTap: (index) {
        context.read<NavBarCubit>().changeIndex(index);
      },
      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          label: "الرئيسية",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.report_outlined),
          label: "الشكاوي",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.notifications_outlined),
          label: "الإشعارات",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.settings_outlined),
          label: "الإعدادات",
        ),
      ],
    );
  }
}
