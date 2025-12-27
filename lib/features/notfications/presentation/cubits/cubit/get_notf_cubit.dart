import 'package:bloc/bloc.dart';
import 'package:flutter_application_1/features/notfications/domain/repo/notf_repo.dart';
import 'package:meta/meta.dart';

import '../../../domain/entities/notf_entity.dart';

part 'get_notf_state.dart';

class GetNotfCubit extends Cubit<GetNotfState> {
  GetNotfCubit(this.notfRepo) : super(GetNotfInitial());
  final NotfRepo notfRepo;

  Future<void> getNotifications() async {
    emit(GetNotfLoading());
    final failureOrNotf = await notfRepo.getNotifications(page: 1);
    failureOrNotf.fold(
      (failure) => emit(GetNotfFailure(errorMessage: failure.errMessage)),
      (notf) => emit(GetNotfSuccess(notifications: notf)),
    );
  }
}
