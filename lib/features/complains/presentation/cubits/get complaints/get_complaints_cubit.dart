import 'package:bloc/bloc.dart';
import 'package:flutter_application_1/features/complains/domain/repo/complains_repo.dart';
import 'package:meta/meta.dart';

import '../../../domain/entities/complaint_entity.dart';

part 'get_complaints_state.dart';

class GetComplaintsCubit extends Cubit<GetComplaintsState> {
  GetComplaintsCubit(this.complainsRepo) : super(GetComplaintsInitial());

  final ComplainsRepo complainsRepo;

  List<ComplaintEntity> complaintsCubit = [];

  int _currentPage = 1; // 👈 نبدأ من 1 مو 0
  bool _isLoadingMore = false; // عشان ما نكرر الطلب
  bool _hasMore = true; // لما تصير false نوقف تحميل

  Future<void> getComplaints({bool isFirstLoad = false}) async {
    // لو مافي داتا زيادة أو أصلاً عم نحمّل حالياً -> لا تعمل شي
    if (_isLoadingMore || !_hasMore) return;

    if (isFirstLoad) {
      emit(GetComplaintsLoading());
    } else {
      emit(GetComplaintsLoadingPagination());
    }

    _isLoadingMore = true;

    final result = await complainsRepo.getComplaints(page: _currentPage);

    result.fold(
      (failure) {
        _isLoadingMore = false;
        if (isFirstLoad) {
          emit(GetComplaintsError(failure: failure.errMessage));
        } else {
          emit(GetComplaintsErrorPagination(failure: failure.errMessage));
        }
      },
      (complaints) {
        _isLoadingMore = false;

        // لو رجع ليست فاضية -> ما عاد في صفحات زيادة
        if (complaints.isEmpty) {
          _hasMore = false;
          emit(GetComplaintsSuccess(complaints: complaintsCubit));
          return;
        }

        complaintsCubit.addAll(complaints);
        _currentPage++; // 👈 جهّز الصفحة الجاية

        emit(GetComplaintsSuccess(complaints: complaintsCubit));
      },
    );
  }

  Future<void> refreshComplaints() async {
    // ريسيت للـ pagination
    complaintsCubit = [];
    _currentPage = 1;
    _hasMore = true;

    await getComplaints(isFirstLoad: true);
  }

  bool get hasMore => _hasMore;
  bool get isLoadingMore => _isLoadingMore;
}
