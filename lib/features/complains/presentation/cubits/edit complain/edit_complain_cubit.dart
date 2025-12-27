import 'package:bloc/bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_application_1/features/complains/domain/repo/complains_repo.dart';
import 'package:meta/meta.dart';

part 'edit_complain_state.dart';

class EditComplainCubit extends Cubit<EditComplainState> {
  EditComplainCubit(this.complainsRepo) : super(EditComplainInitial());

  final ComplainsRepo complainsRepo;

  Future<void> edit({
    required int id,
    String? title,
    String? description,
    String? location,
    List<PlatformFile> attachments = const [],
  }) async {
    emit(EditComplainLoading());

    // ✅ نظّف القيم: إذا فاضية خليها null حتى Laravel "sometimes" يتجاهلها
    final cleanTitle = (title != null && title.trim().isNotEmpty)
        ? title.trim()
        : null;
    final cleanDesc = (description != null && description.trim().isNotEmpty)
        ? description.trim()
        : null;
    final cleanLocation = (location != null && location.trim().isNotEmpty)
        ? location.trim()
        : null;

    // ✅ إذا ما في ولا حقل ولا ملفات، ما تعمل request
    final hasAnyUpdate =
        cleanTitle != null ||
        cleanDesc != null ||
        cleanLocation != null ||
        attachments.isNotEmpty;

    if (!hasAnyUpdate) {
      emit(EditComplainFailure(errorMessage: 'ما في تغييرات لتحديثها.'));
      return;
    }

    final result = await complainsRepo.updateComplaint(
      id: id,
      title: cleanTitle,
      description: cleanDesc,
      location: cleanLocation,
      attachments: attachments, // إذا فاضية repo لازم يتجاهلها
    );

    result.fold(
      (l) => emit(EditComplainFailure(errorMessage: l.errMessage)),
      (_) => emit(EditComplainSuccess()),
    );
  }
}
