import 'package:dartz/dartz.dart';
import 'package:flutter_application_1/core/errors/failures.dart';

import '../entities/notf_entity.dart';

abstract class NotfRepo {
  Future<Either<Failure, List<NotfEntity>>> getNotifications({
    required int page,
  });
}
