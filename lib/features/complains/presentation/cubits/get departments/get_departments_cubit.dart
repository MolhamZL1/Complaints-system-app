import 'package:bloc/bloc.dart';
import 'package:flutter_application_1/features/complains/domain/repo/departments_repo.dart';
import 'package:meta/meta.dart';

import '../../../domain/entities/department_entity.dart';

part 'get_departments_state.dart';

class GetDepartmentsCubit extends Cubit<GetDepartmentsState> {
  GetDepartmentsCubit(this.departmentsRepo) : super(GetDepartmentsInitial());
  final DepartmentsRepo departmentsRepo;
  Future<void> getDepartments({required int governorateId}) async {
    emit(GetDepartmentsLoading());
    final result = await departmentsRepo.getDepartmentsByGovermentId(
      governorateId,
    );
    result.fold(
      (l) => emit(GetDepartmentsFailure(l.errMessage)),
      (r) => emit(GetDepartmentsSuccess(r)),
    );
  }
}
