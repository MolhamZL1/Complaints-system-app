import 'package:dartz/dartz.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_application_1/features/complains/domain/entities/add_complaint_entity.dart';
import 'package:flutter_application_1/features/complains/domain/entities/complain_details_entity.dart';

import '../../../../core/errors/failures.dart';
import '../entities/complaint_entity.dart';

abstract class ComplainsRepo {
  Future<Either<Failure, String>> addComplain(AddComplaintEntity complain);
  Future<Either<Failure, List<ComplaintEntity>>> getComplaints({
    required int page,
  });
  Future<Either<Failure, ComplaintDetailsEntity>> getComplaintById({
    required int id,
  });
  Future<Either<Failure, void>> updateComplaint({
    required int id,
    String? title,
    String? description,
    String? location,
    List<PlatformFile> attachments = const [],
  });
}
