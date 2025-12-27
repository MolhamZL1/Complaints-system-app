import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_application_1/core/errors/failures.dart';
import 'package:flutter_application_1/core/services/database_service.dart';
import 'package:flutter_application_1/features/complains/domain/entities/goverment_entity.dart';
import 'package:flutter_application_1/features/complains/domain/repo/goverments_repo.dart';

import '../../../../core/utils/backend_endpoints.dart';
import '../models/goverment_model.dart';

class GovermentRepoImp implements GovermentsRepo {
  final DatabaseService databaseService;

  GovermentRepoImp({required this.databaseService});
  @override
  Future<Either<Failure, List<GovermentEntity>>> getGoverments() async {
    try {
      final data = await databaseService.getData(
        endpoint: BackendEndPoint.getGoverments,
      );
      List<GovermentEntity> goverments = List<GovermentEntity>.from(
        data["data"].map((e) => GovermentModel.fromJson(e).toEntity()),
      );

      return Right(goverments);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(errMessage: e.toString()));
    }
  }
}
