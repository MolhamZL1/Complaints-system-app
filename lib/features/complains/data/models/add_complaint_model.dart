import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_application_1/features/complains/domain/entities/add_complaint_entity.dart';

class AddComplaintModel {
  final String title;
  final int govermentId;
  final int departmentId;
  final String description;
  final String location;
  final List<PlatformFile> attachments;

  AddComplaintModel({
    required this.title,
    required this.govermentId,
    required this.departmentId,
    required this.description,
    required this.location,
    required this.attachments,
  });

  factory AddComplaintModel.fromEntity(AddComplaintEntity entity) {
    return AddComplaintModel(
      title: entity.title,
      govermentId: entity.govermentId,
      departmentId: entity.departmentId,
      description: entity.description,
      location: entity.location,
      attachments: entity.attachments,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'governorate_id': govermentId,
      'department_id': departmentId,
      'description': description,
      'location': location,
    };
  }

  Future<FormData> toFormData() async {
    final formData = FormData.fromMap(toJson());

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

    return formData;
  }
}
