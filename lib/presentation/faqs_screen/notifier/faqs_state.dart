// ignore_for_file: must_be_immutable

part of 'faqs_notifier.dart';

/// Represents the state of Faqs in the application.
class FaqsState extends Equatable {
  FaqsState({this.faqsModelObj});

  FaqsModel? faqsModelObj;

  @override
  List<Object?> get props => [
        faqsModelObj,
      ];

  FaqsState copyWith({FaqsModel? faqsModelObj}) {
    return FaqsState(
      faqsModelObj: faqsModelObj ?? this.faqsModelObj,
    );
  }
}
