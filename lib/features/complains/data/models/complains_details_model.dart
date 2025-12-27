import 'package:flutter_application_1/features/complains/data/models/department_model.dart';
import 'package:flutter_application_1/features/complains/data/models/goverment_model.dart';

import '../../domain/entities/complain_details_entity.dart';

class ComplaintDetailsModel {
  final int id;
  final String referenceNumber;
  final DepartmentModel departmentEntity;
  final GovermentModel govermentEntity;
  final String title;
  final String description;
  final String location;
  final String status;
  final List<AttachmentModel> attachments;
  final List<LogModel> logs;

  ComplaintDetailsModel({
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

  factory ComplaintDetailsModel.fromJson(Map<String, dynamic> json) {
    return ComplaintDetailsModel(
      id: json['id'],
      referenceNumber: json['reference_number'],
      departmentEntity: DepartmentModel.fromJson(json['department']),
      govermentEntity: GovermentModel.fromJson(json['governorate']),
      title: json['title'],
      description: json['description'],
      location: json['location'],
      status: json['status'],
      attachments: List<AttachmentModel>.from(
        json['attachments'].map((x) => AttachmentModel.fromJson(x)),
      ),
      logs: List<LogModel>.from(json['logs'].map((x) => LogModel.fromJson(x))),
    );
  }
  toEntity() => ComplaintDetailsEntity(
    id: id,
    referenceNumber: referenceNumber,
    departmentEntity: departmentEntity.toEntity(),
    govermentEntity: govermentEntity.toEntity(),
    title: title,
    description: description,
    location: location,
    status: status,
    attachments: List<AttachmentEntity>.from(
      attachments.map((e) => e.toEntity()),
    ),
    logs: List<LogEntity>.from(logs.map((e) => e.toEntity())),
  );
}

class AttachmentModel {
  final int id;
  final String url;

  AttachmentModel({required this.id, required this.url});
  factory AttachmentModel.fromJson(Map<String, dynamic> json) {
    return AttachmentModel(id: json['id'], url: json['file_path']);
  }
  toEntity() => AttachmentEntity(id: id, url: url);
}

class LogModel {
  final int id;
  final String action;
  final String note;
  final String date;

  LogModel({
    required this.id,
    required this.action,
    required this.note,
    required this.date,
  });
  factory LogModel.fromJson(Map<String, dynamic> json) {
    return LogModel(
      id: json['id'],
      action: json['action'],
      note: json['notes'],
      date: json['created_at'],
    );
  }
  toEntity() => LogEntity(id: id, action: action, note: note, date: date);
}
