import 'package:dartz/dartz.dart';
import 'package:flutter_application_1/core/errors/failures.dart';
import 'package:flutter_application_1/features/complains/domain/entities/department_entity.dart';

abstract class DepartmentsRepo {
  Future<Either<Failure, List<DepartmentEntity>>> getDepartmentsByGovermentId(
    int govermentId,
  );
}
