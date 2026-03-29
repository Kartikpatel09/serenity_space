import 'package:equatable/equatable.dart';
import '/core/app_export.dart';
import 'package:serenity_space/presentation/faqs_screen/models/faqs_model.dart';
part 'faqs_state.dart';

final faqsNotifier = StateNotifierProvider<FaqsNotifier, FaqsState>(
    (ref) => FaqsNotifier(FaqsState(faqsModelObj: const FaqsModel())));

/// A notifier that manages the state of a Faqs according to the event that is dispatched to it.
class FaqsNotifier extends StateNotifier<FaqsState> {
  FaqsNotifier(FaqsState state) : super(state);
}
