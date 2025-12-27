import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/complains/presentation/views/widgets/ComplaintCard.dart';
import '../../../domain/entities/home_view_entity.dart';
import 'ComplaintsSummarySection.dart';
import 'HelpSection.dart';
import 'HomeHeader.dart';
import 'NewComplaintBanner.dart';
import 'SectionTitle.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key, required this.homeViewEntity});
  final HomeViewEntity homeViewEntity;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HomeHeader(userName: homeViewEntity.userName),
          SizedBox(height: 16),
          NewComplaintBanner(),
          SizedBox(height: 16),
          ComplaintsSummarySection(
            inProgressCount: homeViewEntity.inProgrssComplains,
            newCount: homeViewEntity.newComplains,
            rejectedCount: homeViewEntity.rejectedComplains,
            resolvedCount: homeViewEntity.resolvedComplains,
          ),

          SizedBox(height: 16),
          SectionTitle(
            title:
                "شكاوي بحاجة لتعديل (${homeViewEntity.complaintsNeedsUpdate.length})",
          ),
          ...homeViewEntity.complaintsNeedsUpdate.map(
            (e) => ComplaintCard(complaint: e),
          ),
          SizedBox(height: 24),
          HelpSection(),
          SizedBox(height: 16),
        ],
      ),
    );
  }
}
