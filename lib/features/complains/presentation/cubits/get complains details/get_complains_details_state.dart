part of 'get_complains_details_cubit.dart';

@immutable
sealed class GetComplainsDetailsState {}

final class GetComplainsDetailsInitial extends GetComplainsDetailsState {}

final class GetComplainsDetailsLoading extends GetComplainsDetailsState {}

final class GetComplainsDetailsSuccess extends GetComplainsDetailsState {
  final ComplaintDetailsEntity complaintDetails;

  GetComplainsDetailsSuccess({required this.complaintDetails});
}

final class GetComplainsDetailsError extends GetComplainsDetailsState {
  final String message;

  GetComplainsDetailsError({required this.message});
}
