import '../../domain/entities/goverment_entity.dart';

class GovermentModel {
  final int id;
  final String name;

  GovermentModel({required this.id, required this.name});

  factory GovermentModel.fromJson(Map<String, dynamic> json) {
    return GovermentModel(id: json['id'], name: json['name']);
  }
  toEntity() {
    return GovermentEntity(id: id, name: name);
  }
}
