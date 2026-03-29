import 'package:equatable/equatable.dart';
import '/core/app_export.dart';
import 'package:serenity_space/presentation/reportanissue_screen/models/reportanissue_model.dart';
part 'reportanissue_state.dart';

final reportanissueNotifier = StateNotifierProvider<ReportanissueNotifier,
        ReportanissueState>(
    (ref) => ReportanissueNotifier(
        ReportanissueState(reportanissueModelObj: const ReportanissueModel())));

/// A notifier that manages the state of a Reportanissue according to the event that is dispatched to it.
class ReportanissueNotifier extends StateNotifier<ReportanissueState> {
  ReportanissueNotifier(ReportanissueState state) : super(state);
}
