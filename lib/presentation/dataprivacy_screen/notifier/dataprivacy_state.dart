// ignore_for_file: must_be_immutable

part of 'dataprivacy_notifier.dart';

/// Represents the state of Dataprivacy in the application.
class DataprivacyState extends Equatable {
  DataprivacyState({this.dataprivacyModelObj});

  DataprivacyModel? dataprivacyModelObj;

  @override
  List<Object?> get props => [
        dataprivacyModelObj,
      ];

  DataprivacyState copyWith({DataprivacyModel? dataprivacyModelObj}) {
    return DataprivacyState(
      dataprivacyModelObj: dataprivacyModelObj ?? this.dataprivacyModelObj,
    );
  }
}
