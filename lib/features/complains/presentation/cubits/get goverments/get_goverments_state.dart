part of 'get_goverments_cubit.dart';

@immutable
sealed class GetGovermentsState {}

final class GetGovermentsInitial extends GetGovermentsState {}

final class GetGovermentsSuccess extends GetGovermentsState {
  final List<GovermentEntity> goverments;

  GetGovermentsSuccess({required this.goverments});
}

final class GetGovermentsError extends GetGovermentsState {
  final String message;

  GetGovermentsError({required this.message});
}

final class GetGovermentsLoading extends GetGovermentsState {}
