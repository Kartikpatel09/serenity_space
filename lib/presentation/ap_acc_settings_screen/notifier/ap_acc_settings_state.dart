// ignore_for_file: must_be_immutable

part of 'ap_acc_settings_notifier.dart';

/// Represents the state of ApAccSettings in the application.
class ApAccSettingsState extends Equatable {
  ApAccSettingsState({this.apAccSettingsModelObj});

  ApAccSettingsModel? apAccSettingsModelObj;

  @override
  List<Object?> get props => [
        apAccSettingsModelObj,
      ];

  ApAccSettingsState copyWith({ApAccSettingsModel? apAccSettingsModelObj}) {
    return ApAccSettingsState(
      apAccSettingsModelObj:
          apAccSettingsModelObj ?? this.apAccSettingsModelObj,
    );
  }
}
