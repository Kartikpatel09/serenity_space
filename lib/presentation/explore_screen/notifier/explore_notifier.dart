import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import '/core/app_export.dart';
import 'package:serenity_space/presentation/explore_screen/models/explore_model.dart';
part 'explore_state.dart';

final exploreNotifier = StateNotifierProvider<ExploreNotifier, ExploreState>(
    (ref) => ExploreNotifier(ExploreState(
        searchController: TextEditingController(),
        exploreModelObj: const ExploreModel())));

/// A notifier that manages the state of a Explore according to the event that is dispatched to it.
class ExploreNotifier extends StateNotifier<ExploreState> {
  ExploreNotifier(ExploreState state) : super(state);
}
