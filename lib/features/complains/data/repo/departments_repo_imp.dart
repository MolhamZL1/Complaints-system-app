import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_application_1/core/errors/failures.dart';
import 'package:flutter_application_1/core/services/database_service.dart';
import 'package:flutter_application_1/features/complains/domain/entities/department_entity.dart';
import 'package:flutter_application_1/features/complains/domain/repo/departments_repo.dart';

import '../../../../core/utils/backend_endpoints.dart';
import '../models/department_model.dart';

class DepartmentsRepoImp implements DepartmentsRepo {
  final DatabaseService databaseService;

  DepartmentsRepoImp({required this.databaseService});
  @override
  Future<Either<Failure, List<DepartmentEntity>>> getDepartmentsByGovermentId(
    int govermentId,
  ) async {
    try {
      final data = await databaseService.getData(
        endpoint: BackendEndPoint.getDepartmentsByGovermentId,
        quary: {"governorate_id": govermentId},
      );
      List<DepartmentEntity> departments = List<DepartmentEntity>.from(
        data["data"].map((e) => DepartmentModel.fromJson(e).toEntity()),
      );

      return Right(departments);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(errMessage: e.toString()));
    }
  }
}
