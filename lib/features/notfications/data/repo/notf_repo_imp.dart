import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import 'package:flutter_application_1/core/errors/failures.dart';
import 'package:flutter_application_1/features/notfications/data/models/notf_model.dart';

import 'package:flutter_application_1/features/notfications/domain/entities/notf_entity.dart';

import '../../../../core/services/database_service.dart';
import '../../../../core/utils/backend_endpoints.dart';
import '../../domain/repo/notf_repo.dart';

class NotfRepoImp implements NotfRepo {
  final DatabaseService databaseService;

  NotfRepoImp({required this.databaseService});
  @override
  Future<Either<Failure, List<NotfEntity>>> getNotifications({
    required int page,
  }) async {
    try {
      final data = await databaseService.getData(
        endpoint: BackendEndPoint.getNotifications,
        quary: {"page": page},
      );
      List<NotfEntity> notfs = List<NotfEntity>.from(
        data["data"].map((e) => e),
      );

      return Right(notfs);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(errMessage: e.toString()));
    }
  }
}
