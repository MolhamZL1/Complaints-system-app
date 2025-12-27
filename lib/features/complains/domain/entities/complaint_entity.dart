import 'package:flutter_application_1/features/complains/domain/entities/department_entity.dart';
import 'package:flutter_application_1/features/complains/domain/entities/goverment_entity.dart';

class ComplaintEntity {
  final int id;
  final String referenceNumber;

  final DepartmentEntity departmentEntity;
  final GovermentEntity govermentEntity;
  final String title;
  final String description;
  final String location;
  final String status;

  ComplaintEntity({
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
