// ignore_for_file: must_be_immutable

import 'package:equatable/equatable.dart';

/// This class defines the variables used in the [explore_screen],
/// and is typically used to hold data that is passed between different parts of the application.
class ExploreModel extends Equatable {
  const ExploreModel();

  ExploreModel copyWith() {
    return const ExploreModel();
  }

  @override
  List<Object?> get props => [];
}
