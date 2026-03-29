// ignore_for_file: must_be_immutable

part of 'reportanissue_notifier.dart';

/// Represents the state of Reportanissue in the application.
class ReportanissueState extends Equatable {
  ReportanissueState({this.reportanissueModelObj});

  ReportanissueModel? reportanissueModelObj;

  @override
  List<Object?> get props => [
        reportanissueModelObj,
      ];

  ReportanissueState copyWith({ReportanissueModel? reportanissueModelObj}) {
    return ReportanissueState(
      reportanissueModelObj:
          reportanissueModelObj ?? this.reportanissueModelObj,
    );
  }
}
