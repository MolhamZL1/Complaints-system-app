part of 'get_complaints_cubit.dart';

@immutable
sealed class GetComplaintsState {}

final class GetComplaintsInitial extends GetComplaintsState {}

final class GetComplaintsLoading extends GetComplaintsState {}

final class GetComplaintsSuccess extends GetComplaintsState {
  final List<ComplaintEntity> complaints;
  GetComplaintsSuccess({required this.complaints});
}

final class GetComplaintsError extends GetComplaintsState {
  final String failure;
  GetComplaintsError({required this.failure});
}

final class GetComplaintsErrorPagination extends GetComplaintsState {
  final String failure;
  GetComplaintsErrorPagination({required this.failure});
}

final class GetComplaintsLoadingPagination extends GetComplaintsState {}
