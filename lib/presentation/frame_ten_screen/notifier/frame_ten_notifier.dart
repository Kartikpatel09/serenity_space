import 'package:equatable/equatable.dart';
import '/core/app_export.dart';
import 'package:serenity_space/presentation/frame_ten_screen/models/frame_ten_model.dart';
part 'frame_ten_state.dart';

final frameTenNotifier = StateNotifierProvider<FrameTenNotifier, FrameTenState>(
    (ref) => FrameTenNotifier(
        FrameTenState(frameTenModelObj: const FrameTenModel())));

/// A notifier that manages the state of a FrameTen according to the event that is dispatched to it.
class FrameTenNotifier extends StateNotifier<FrameTenState> {
  FrameTenNotifier(FrameTenState state) : super(state);
}
