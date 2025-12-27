import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/home_view_entity.dart';

abstract class HomeViewRepo {
  Future<Either<Failure, HomeViewEntity>> getHomeView();
}
