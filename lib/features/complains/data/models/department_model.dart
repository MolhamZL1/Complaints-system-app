import 'package:flutter_application_1/features/complains/domain/entities/department_entity.dart';

class DepartmentModel {
  final int id;
  final String name;

  DepartmentModel({required this.id, required this.name});
  factory DepartmentModel.fromJson(Map<String, dynamic> json) {
    return DepartmentModel(id: json['id'], name: json['name']);
  }
  toEntity() {
    return DepartmentEntity(id: id, name: name);
  }
}
