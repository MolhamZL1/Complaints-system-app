import 'package:dartz/dartz.dart';
import 'package:flutter_application_1/core/errors/failures.dart';

import '../entities/goverment_entity.dart';

abstract class GovermentsRepo {
  Future<Either<Failure, List<GovermentEntity>>> getGoverments();
}
