import 'package:flutter_application_1/features/complains/domain/entities/department_entity.dart';
import 'package:flutter_application_1/features/complains/domain/entities/goverment_entity.dart';

class ComplaintDetailsEntity {
  final int id;
  final String referenceNumber;

  final DepartmentEntity departmentEntity;
  final GovermentEntity govermentEntity;
  final String title;
  final String description;
  final String location;
  final String status;
  final List<AttachmentEntity> attachments;
  final List<LogEntity> logs;

  ComplaintDetailsEntity({
    required this.attachments,
    required this.logs,
    required this.id,
    required this.referenceNumber,
    required this.departmentEntity,
    required this.govermentEntity,
    required this.title,
    required this.description,
    required this.location,
    required this.status,
  });
}

class AttachmentEntity {
  final int id;
  final String url;

  AttachmentEntity({required this.id, required this.url});
}

class LogEntity {
  final int id;
  final String action;
  final String note;
  final String date;

  LogEntity({
    required this.id,
    required this.action,
    required this.note,
    required this.date,
  });
}
