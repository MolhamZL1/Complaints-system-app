import 'package:bloc/bloc.dart';
import 'package:flutter_application_1/features/complains/domain/entities/add_complaint_entity.dart';
import 'package:flutter_application_1/features/complains/domain/repo/complains_repo.dart';
import 'package:meta/meta.dart';

part 'add_complaint_state.dart';

class AddComplaintCubit extends Cubit<AddComplaintState> {
  AddComplaintCubit(this.complainsRepo) : super(AddComplaintInitial());
  final ComplainsRepo complainsRepo;

  Future<void> addComplaint({
    required AddComplaintEntity addComplaintEntity,
  }) async {
    emit(AddComplaintLoading());
    final result = await complainsRepo.addComplain(addComplaintEntity);
    result.fold(
      (failure) => emit(AddComplaintFailure(failure.errMessage)),
      (refrenceCode) => emit(AddComplaintSuccess(refrenceCode: refrenceCode)),
    );
  }
}
