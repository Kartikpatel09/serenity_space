import 'package:equatable/equatable.dart';
import '/core/app_export.dart';
import '../models/mindfulnesscomponent_item_model.dart';
import 'package:serenity_space/presentation/home_screen/models/home_model.dart';
part 'home_state.dart';

final homeNotifier = StateNotifierProvider<HomeNotifier, HomeState>(
    (ref) => HomeNotifier(HomeState(
            homeModelObj: HomeModel(mindfulnesscomponentItemList: [
          MindfulnesscomponentItemModel(
              image: ImageConstant.img29265421,
              text: "Mindfulness",
              thumbsUpImage: ImageConstant.imgThumbsUp)
        ]))));

/// A notifier that manages the state of a Home according to the event that is dispatched to it.
class HomeNotifier extends StateNotifier<HomeState> {
  HomeNotifier(HomeState state) : super(state);
}
