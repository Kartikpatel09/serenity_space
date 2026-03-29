import 'package:equatable/equatable.dart';
import '/core/app_export.dart';
import 'package:serenity_space/presentation/aboutus_screen/models/aboutus_model.dart';
part 'aboutus_state.dart';

final aboutusNotifier = StateNotifierProvider<AboutusNotifier, AboutusState>(
    (ref) =>
        AboutusNotifier(AboutusState(aboutusModelObj: const AboutusModel())));

/// A notifier that manages the state of a Aboutus according to the event that is dispatched to it.
class AboutusNotifier extends StateNotifier<AboutusState> {
  AboutusNotifier(AboutusState state) : super(state);
}
