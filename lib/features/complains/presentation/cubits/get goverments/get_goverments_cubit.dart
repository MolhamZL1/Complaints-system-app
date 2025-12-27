import 'package:bloc/bloc.dart';
import 'package:flutter_application_1/features/complains/domain/entities/goverment_entity.dart';
import 'package:flutter_application_1/features/complains/domain/repo/goverments_repo.dart';
import 'package:meta/meta.dart';

part 'get_goverments_state.dart';

class GetGovermentsCubit extends Cubit<GetGovermentsState> {
  GetGovermentsCubit(this.govermentsRepo) : super(GetGovermentsInitial());
  final GovermentsRepo govermentsRepo;

  Future<void> getGoverments() async {
    emit(GetGovermentsLoading());
    final goverments = await govermentsRepo.getGoverments();
    goverments.fold(
      (failure) => emit(GetGovermentsError(message: failure.errMessage)),
      (goverments) => emit(GetGovermentsSuccess(goverments: goverments)),
    );
  }
}
