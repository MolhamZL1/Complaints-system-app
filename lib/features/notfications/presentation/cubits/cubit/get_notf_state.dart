part of 'get_notf_cubit.dart';

@immutable
sealed class GetNotfState {}

final class GetNotfInitial extends GetNotfState {}

final class GetNotfLoading extends GetNotfState {}

final class GetNotfSuccess extends GetNotfState {
  GetNotfSuccess({required this.notifications});
  final List<NotfEntity> notifications;
}

final class GetNotfFailure extends GetNotfState {
  GetNotfFailure({required this.errorMessage});
  final String errorMessage;
}
