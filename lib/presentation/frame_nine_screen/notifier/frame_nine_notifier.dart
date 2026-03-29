import 'package:equatable/equatable.dart';
import '/core/app_export.dart';
import 'package:serenity_space/presentation/frame_nine_screen/models/frame_nine_model.dart';
part 'frame_nine_state.dart';

final frameNineNotifier =
    StateNotifierProvider<FrameNineNotifier, FrameNineState>((ref) =>
        FrameNineNotifier(
            FrameNineState(frameNineModelObj: const FrameNineModel())));

/// A notifier that manages the state of a FrameNine according to the event that is dispatched to it.
class FrameNineNotifier extends StateNotifier<FrameNineState> {
  FrameNineNotifier(FrameNineState state) : super(state);
}
