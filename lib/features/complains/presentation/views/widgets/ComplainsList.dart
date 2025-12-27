import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/complains/domain/entities/department_entity.dart';
import 'package:flutter_application_1/features/complains/domain/entities/goverment_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../domain/entities/complaint_entity.dart';
import '../../cubits/get complaints/get_complaints_cubit.dart';
import 'ComplaintCard.dart';

class ComplainsList extends StatefulWidget {
  const ComplainsList({super.key, required this.complains});
  final List<ComplaintEntity> complains;

  @override
  State<ComplainsList> createState() => _ComplainsListState();
}

class _ComplainsListState extends State<ComplainsList> {
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!scrollController.hasClients) return;

    final maxScroll = scrollController.position.maxScrollExtent;
    final currentScroll = scrollController.position.pixels;

    // لما نقترب من آخر القائمة
    if (currentScroll >= maxScroll - 200) {
      final cubit = context.read<GetComplaintsCubit>();

      // استبدل هذول الشرطين حسب الكود اللي عاملناه في الكيوبت
      if (!cubit.isLoadingMore && cubit.hasMore) {
        cubit.getComplaints(); // تحميل الصفحة التالية
      }
    }
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<GetComplaintsCubit>();
    final isLoadingMore = cubit.isLoadingMore;
    final hasMore = cubit.hasMore;

    // 1️⃣ في حالة أول تحميل بدون داتا (ممكن تستخدمها بدل شاشة Loading كاملة)
    if (widget.complains.isEmpty && isLoadingMore) {
      return ListView(controller: scrollController, children: getLoading());
    }

    // 2️⃣ في حالة في داتا، ونضيف Skeletons في النهاية لو عم نحمّل المزيد
    final loadingSkeletons = (isLoadingMore && hasMore)
        ? getLoading()
        : <Widget>[];

    return ListView.builder(
      controller: scrollController,
      itemCount: widget.complains.length + loadingSkeletons.length,
      itemBuilder: (context, index) {
        if (index < widget.complains.length) {
          // العناصر الحقيقية
          return ComplaintCard(complaint: widget.complains[index]);
        } else {
          // عناصر الـ Skeleton
          final skeletonIndex = index - widget.complains.length;
          return loadingSkeletons[skeletonIndex];
        }
      },
    );
  }

  // 🔹 هنا نستخدم نفس getLoading اللي انت كاتبها
  List<Widget> getLoading() {
    return [
      Skeletonizer(
        child: ComplaintCard(
          complaint: ComplaintEntity(
            id: 1,
            departmentEntity: DepartmentEntity(id: 1, name: "Department 1"),
            govermentEntity: GovermentEntity(id: 1, name: "Government 1"),
            title: 'Complaint 1',
            description: 'This is a test complaint',
            status: 'Open',
            referenceNumber: 'COMP-001',
            location: 'Location 1',
          ),
        ),
      ),
      Skeletonizer(
        child: ComplaintCard(
          complaint: ComplaintEntity(
            id: 1,
            departmentEntity: DepartmentEntity(id: 1, name: "Department 1"),
            govermentEntity: GovermentEntity(id: 1, name: "Government 1"),
            title: 'Complaint 1',
            description: 'This is a test complaint',
            status: 'Open',
            referenceNumber: 'COMP-001',
            location: 'Location 1',
          ),
        ),
      ),
      Skeletonizer(
        child: ComplaintCard(
          complaint: ComplaintEntity(
            id: 1,
            departmentEntity: DepartmentEntity(id: 1, name: "Department 1"),
            govermentEntity: GovermentEntity(id: 1, name: "Government 1"),
            title: 'Complaint 1',
            description: 'This is a test complaint',
            status: 'Open',
            referenceNumber: 'COMP-001',
            location: 'Location 1',
          ),
        ),
      ),
    ];
  }
}
