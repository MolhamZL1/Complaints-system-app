import 'package:flutter_application_1/features/complains/domain/entities/complaint_entity.dart';

class HomeViewEntity {
  final String userName;
  final int totalComplains;
  final int newComplains;
  final int inProgrssComplains;
  final int resolvedComplains;
  final int rejectedComplains;
  final int needsUpdateComplains;
  final List<ComplaintEntity> complaintsNeedsUpdate;

  HomeViewEntity({
    required this.complaintsNeedsUpdate,
    required this.userName,
    required this.totalComplains,
    required this.newComplains,
    required this.inProgrssComplains,
    required this.resolvedComplains,
    required this.rejectedComplains,
    required this.needsUpdateComplains,
  });
}
