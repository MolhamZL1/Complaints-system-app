part of 'get_departments_cubit.dart';

@immutable
sealed class GetDepartmentsState {}

final class GetDepartmentsInitial extends GetDepartmentsState {}

final class GetDepartmentsLoading extends GetDepartmentsState {}

final class GetDepartmentsSuccess extends GetDepartmentsState {
  final List<DepartmentEntity> departments;

  GetDepartmentsSuccess(this.departments);
}

final class GetDepartmentsFailure extends GetDepartmentsState {
  final String message;
  GetDepartmentsFailure(this.message);
}
