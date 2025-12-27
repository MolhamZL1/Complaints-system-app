import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/complains/presentation/cubits/get complaints/get_complaints_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/widgets/CustomEmptyDataMessageCustomEmptyDataMessage.dart';
import '../../../../../core/widgets/CustomErrorMessage.dart';
import 'ComplaintCard.dart';

class ComplainsViewBody extends StatefulWidget {
  const ComplainsViewBody({super.key});

  @override
  State<ComplainsViewBody> createState() => _ComplainsViewBodyState();
}

class _ComplainsViewBodyState extends State<ComplainsViewBody> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    // أول مرة نجيب الشكاوى (لو ما كنت عاملها بمكان تاني)
    context.read<GetComplaintsCubit>().getComplaints(isFirstLoad: true);

    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final cubit = context.read<GetComplaintsCubit>();

    if (!_scrollController.hasClients) return;

    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;

    if (currentScroll >= maxScroll - 200) {
      if (!cubit.isLoadingMore && cubit.hasMore) {
        cubit.getComplaints(); // تحميل الصفحة الجاية
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  List<Widget> _getLoadingSkeleton() {
    // نفس getLoading اللي عملته انت لكن كـ List<Widget>
    return [_buildSkeletonCard(), _buildSkeletonCard(), _buildSkeletonCard()];
  }

  Widget _buildSkeletonCard() {
    // تقدر تنقل الكود اللي عندك هون أو تستخدم Skeletonizer مباشرة
    // مثال بسيط (استبدله بكودك الحقيقي):
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () => context.read<GetComplaintsCubit>().refreshComplaints(),
      child: BlocBuilder<GetComplaintsCubit, GetComplaintsState>(
        builder: (context, state) {
          final cubit = context.read<GetComplaintsCubit>();
          final complaints = cubit.complaintsCubit;
          final isInitialLoading =
              state is GetComplaintsLoading && complaints.isEmpty;
          final isErrorInitial =
              state is GetComplaintsError && complaints.isEmpty;

          return CustomScrollView(
            controller: _scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              // 🔹 الهيدر (النص) كـ Sliver
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  child: Text(
                    'لإعادة تحميل الشكاوى، قم بالتمرير لأسفل.',
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ),
              ),

              // 🔹 في حالة أول تحميل: Skeleton أو Loader
              if (isInitialLoading)
                SliverList(
                  delegate: SliverChildListDelegate(_getLoadingSkeleton()),
                )
              else if (isErrorInitial)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: CustomErrorMessage(message: (state).failure),
                  ),
                )
              else if (complaints.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: const Center(
                    child: CustomEmptyDataMessage(
                      message: 'لا توجد شكاوى حالياً.',
                    ),
                  ),
                )
              else ...[
                // 🔹 قائمة الشكاوى
                SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final complaint = complaints[index];
                    return ComplaintCard(complaint: complaint);
                  }, childCount: complaints.length),
                ),

                // 🔹 Skeleton تحميل المزيد (pagination) في آخر الليست
                if (cubit.isLoadingMore && cubit.hasMore)
                  SliverList(
                    delegate: SliverChildListDelegate(_getLoadingSkeleton()),
                  ),
              ],
            ],
          );
        },
      ),
    );
  }
}
