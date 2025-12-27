import 'package:bloc/bloc.dart';
import 'package:flutter_application_1/features/complains/domain/repo/complains_repo.dart';
import 'package:meta/meta.dart';

import '../../../domain/entities/complain_details_entity.dart';

part 'get_complains_details_state.dart';

class GetComplainsDetailsCubit extends Cubit<GetComplainsDetailsState> {
  GetComplainsDetailsCubit(this.complainsRepo)
    : super(GetComplainsDetailsInitial());
  final ComplainsRepo complainsRepo;
  ComplaintDetailsEntity? complaintDetailsEntity;
  getComplainsDetails(int id) async {
    emit(GetComplainsDetailsLoading());
    final result = await complainsRepo.getComplaintById(id: id);
    result.fold(
      (failure) => emit(GetComplainsDetailsError(message: failure.errMessage)),
      (complainDetails) {
        complaintDetailsEntity = complainDetails;
        emit(GetComplainsDetailsSuccess(complaintDetails: complainDetails));
      },
    );
  }
}
