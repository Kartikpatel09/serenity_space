// ignore_for_file: must_be_immutable

part of 'aboutus_notifier.dart';

/// Represents the state of Aboutus in the application.
class AboutusState extends Equatable {
  AboutusState({this.aboutusModelObj});

  AboutusModel? aboutusModelObj;

  @override
  List<Object?> get props => [
        aboutusModelObj,
      ];

  AboutusState copyWith({AboutusModel? aboutusModelObj}) {
    return AboutusState(
      aboutusModelObj: aboutusModelObj ?? this.aboutusModelObj,
    );
  }
}
