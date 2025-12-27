import 'package:file_picker/file_picker.dart';

class AddComplaintEntity {
  final String title;
  final int govermentId;
  final int departmentId;
  final String description;
  final String location;
  final List<PlatformFile> attachments;

  AddComplaintEntity({
    required this.title,
    required this.govermentId,
    required this.departmentId,
    required this.description,
    required this.location,
    required this.attachments,
  });
}
