import 'package:flutter_application_1/features/complains/data/repo/complains_repo_imp.dart';
import 'package:flutter_application_1/features/complains/data/repo/goverment_repo_imp.dart';
import 'package:flutter_application_1/features/complains/domain/repo/complains_repo.dart';
import 'package:flutter_application_1/features/complains/domain/repo/departments_repo.dart';
import 'package:flutter_application_1/features/complains/domain/repo/goverments_repo.dart';
import 'package:flutter_application_1/features/home/data/repo/home_view_repo_imp.dart';
import 'package:flutter_application_1/features/home/domain/repo/home_view_repo.dart';
import 'package:get_it/get_it.dart';

import '../../features/auth/data/repo/auth_repo_imp.dart';
import '../../features/auth/domain/repo/auth_repo.dart';
import '../../features/complains/data/repo/departments_repo_imp.dart';
import '../../features/notfications/data/repo/notf_repo_imp.dart';
import '../../features/notfications/domain/repo/notf_repo.dart';
import 'api_service.dart';
import 'database_service.dart';

final getIt = GetIt.instance;

setupSingltonGetIt() async {
  getIt.registerSingleton<DatabaseService>(ApiService());
  getIt.registerSingleton<AuthRepo>(
    AuthRepoImp(databaseService: getIt.get<DatabaseService>()),
  );
  getIt.registerSingleton<HomeViewRepo>(
    HomeViewRepoImp(databaseService: getIt.get<DatabaseService>()),
  );
  getIt.registerSingleton<GovermentsRepo>(
    GovermentRepoImp(databaseService: getIt.get<DatabaseService>()),
  );
  getIt.registerSingleton<DepartmentsRepo>(
    DepartmentsRepoImp(databaseService: getIt.get<DatabaseService>()),
  );
  getIt.registerSingleton<ComplainsRepo>(
    ComplainsRepoImp(databaseService: getIt.get<DatabaseService>()),
  );
  getIt.registerSingleton<NotfRepo>(
    NotfRepoImp(databaseService: getIt.get<DatabaseService>()),
  );
}
