import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/src/platform_file.dart';
import 'package:flutter_application_1/core/errors/failures.dart';
import 'package:flutter_application_1/core/services/database_service.dart';
import 'package:flutter_application_1/features/complains/data/models/complain_model.dart';
import 'package:flutter_application_1/features/complains/data/models/complains_details_model.dart';
import 'package:flutter_application_1/features/complains/domain/entities/add_complaint_entity.dart';
import 'package:flutter_application_1/features/complains/domain/entities/complain_details_entity.dart';
import 'package:flutter_application_1/features/complains/domain/entities/complaint_entity.dart';
import 'package:flutter_application_1/features/complains/domain/repo/complains_repo.dart';

import '../../../../core/utils/backend_endpoints.dart';
import '../models/add_complaint_model.dart';

class ComplainsRepoImp implements ComplainsRepo {
  final DatabaseService databaseService;

  ComplainsRepoImp({required this.databaseService});
  @override
  Future<Either<Failure, String>> addComplain(
    AddComplaintEntity complain,
  ) async {
    try {
      final model = AddComplaintModel.fromEntity(complain);

      final formData = await model.toFormData();

      final data = await databaseService.addData(
        endpoint: BackendEndPoint.addComplain,
        data: formData,
      );
      String refrenceCode = data["data"]["reference_number"];

      return Right(refrenceCode);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(errMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ComplaintEntity>>> getComplaints({
    required int page,
  }) async {
    try {
      final data = await databaseService.getData(
        endpoint: BackendEndPoint.getComplains,
        quary: {"page": page},
      );
      List<ComplaintEntity> complains = List<ComplaintEntity>.from(
        data["data"]["data"].map((e) => ComplainModel.fromJson(e).toEntity()),
      );

      return Right(complains);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(errMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ComplaintDetailsEntity>> getComplaintById({
    required int id,
  }) async {
    try {
      final data = await databaseService.getData(
        endpoint: BackendEndPoint.getComplainById,
        rowid: id.toString(),
      );
      ComplaintDetailsEntity complain = ComplaintDetailsModel.fromJson(
        data["data"],
      ).toEntity();

      return Right(complain);
    } catch (e) {
      if (e is DioException) {
        log(e.toString());

        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(errMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateComplaint({
    required int id,
    String? title,
    String? description,
    String? location,
    List<PlatformFile> attachments = const [],
  }) async {
    try {
      final formData = FormData.fromMap({
        "title": title,
        "description": description,
        "location": location,
      });

      for (final file in attachments) {
        MultipartFile multipart;

        if (file.bytes != null) {
          multipart = MultipartFile.fromBytes(file.bytes!, filename: file.name);
        } else if (file.path != null) {
          multipart = await MultipartFile.fromFile(
            file.path!,
            filename: file.name,
          );
        } else {
          continue;
        }

        formData.files.add(MapEntry('attachments[]', multipart));
      }
      await databaseService.addData(
        endpoint: BackendEndPoint.editComplainById,
        rowid: id.toString(),
        data: formData,
      );
      return Right(null);
    } catch (e) {
      if (e is DioException) {
        log(e.toString());

        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(errMessage: e.toString()));
    }
  }
}
