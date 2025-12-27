part of 'edit_complain_cubit.dart';

@immutable
sealed class EditComplainState {}

final class EditComplainInitial extends EditComplainState {}

final class EditComplainLoading extends EditComplainState {}

final class EditComplainSuccess extends EditComplainState {}

final class EditComplainFailure extends EditComplainState {
  final String errorMessage;

  EditComplainFailure({required this.errorMessage});
}
