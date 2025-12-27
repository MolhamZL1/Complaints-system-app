import 'package:flutter_application_1/features/complains/data/models/department_model.dart';
import 'package:flutter_application_1/features/complains/data/models/goverment_model.dart';
import 'package:flutter_application_1/features/complains/domain/entities/complaint_entity.dart';

class ComplainModel {
  final int id;
  final String referenceNumber;
  final DepartmentModel departmentModel;
  final GovermentModel govermentModel;
  final String title;
  final String description;
  final String location;
  final String status;

  ComplainModel({
    required this.id,
    required this.referenceNumber,
    required this.departmentModel,
    required this.govermentModel,
    required this.title,
    required this.description,
    required this.location,
    required this.status,
  });
  factory ComplainModel.fromJson(Map<String, dynamic> json) {
    return ComplainModel(
      id: json['id'],
      referenceNumber: json['reference_number'],
      departmentModel: DepartmentModel.fromJson(json['department']),
      govermentModel: GovermentModel.fromJson(json['governorate']),
      title: json['title'],
      description: json['description'],
      location: json['location'],
      status: json['status'],
    );
  }
  ComplaintEntity toEntity() {
    return ComplaintEntity(
      id: id,
      referenceNumber: referenceNumber,
      departmentEntity: departmentModel.toEntity(),
      govermentEntity: govermentModel.toEntity(),
      title: title,
      description: description,
      location: location,
      status: status,
    );
  }
}
