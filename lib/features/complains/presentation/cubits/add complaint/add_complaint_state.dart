part of 'add_complaint_cubit.dart';

@immutable
sealed class AddComplaintState {}

final class AddComplaintInitial extends AddComplaintState {}

final class AddComplaintLoading extends AddComplaintState {}

final class AddComplaintSuccess extends AddComplaintState {
  final String refrenceCode;

  AddComplaintSuccess({required this.refrenceCode});
}

final class AddComplaintFailure extends AddComplaintState {
  final String errorMessage;

  AddComplaintFailure(this.errorMessage);
}
