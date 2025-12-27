import 'package:flutter_application_1/features/complains/data/models/complain_model.dart';
import 'package:flutter_application_1/features/home/domain/entities/home_view_entity.dart';

class HomeViewModel {
  final String userName;
  final int totalComplains;
  final int newComplains;
  final int inProgrssComplains;
  final int resolvedComplains;
  final int rejectedComplains;
  final int needsUpdateComplains;
  final List<ComplainModel> complaintsNeedsUpdate;

  HomeViewModel({
    required this.userName,
    required this.totalComplains,
    required this.newComplains,
    required this.inProgrssComplains,
    required this.resolvedComplains,
    required this.rejectedComplains,
    required this.needsUpdateComplains,
    required this.complaintsNeedsUpdate,
  });

  factory HomeViewModel.fromJson(Map<String, dynamic> json) => HomeViewModel(
    userName: json["user"]["name"],
    totalComplains: json["summary"]["total"],
    newComplains: json["summary"]["new"],
    inProgrssComplains: json["summary"]["in_progress"],
    resolvedComplains: json["summary"]["resolved"],
    rejectedComplains: json["summary"]["rejected"],
    needsUpdateComplains: json["summary"]["needs_update"],
    complaintsNeedsUpdate: List<ComplainModel>.from(
      json["complaints needs update"].map((x) => ComplainModel.fromJson(x)),
    ),
  );
  toEntity() => HomeViewEntity(
    userName: userName,
    totalComplains: totalComplains,
    newComplains: newComplains,
    inProgrssComplains: inProgrssComplains,
    resolvedComplains: resolvedComplains,
    rejectedComplains: rejectedComplains,
    needsUpdateComplains: needsUpdateComplains,
    complaintsNeedsUpdate: complaintsNeedsUpdate
        .map((e) => e.toEntity())
        .toList(),
  );
}
