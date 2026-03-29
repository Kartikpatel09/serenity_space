import 'package:equatable/equatable.dart';
import '/core/app_export.dart';
import 'package:serenity_space/presentation/ap_acc_settings_screen/models/ap_acc_settings_model.dart';
part 'ap_acc_settings_state.dart';

final apAccSettingsNotifier = StateNotifierProvider<ApAccSettingsNotifier,
        ApAccSettingsState>(
    (ref) => ApAccSettingsNotifier(
        ApAccSettingsState(apAccSettingsModelObj: const ApAccSettingsModel())));

/// A notifier that manages the state of a ApAccSettings according to the event that is dispatched to it.
class ApAccSettingsNotifier extends StateNotifier<ApAccSettingsState> {
  ApAccSettingsNotifier(ApAccSettingsState state) : super(state);
}
