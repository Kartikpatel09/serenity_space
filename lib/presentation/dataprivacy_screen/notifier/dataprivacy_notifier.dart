import 'package:equatable/equatable.dart';
import '/core/app_export.dart';
import 'package:serenity_space/presentation/dataprivacy_screen/models/dataprivacy_model.dart';
part 'dataprivacy_state.dart';

final dataprivacyNotifier =
    StateNotifierProvider<DataprivacyNotifier, DataprivacyState>((ref) =>
        DataprivacyNotifier(
            DataprivacyState(dataprivacyModelObj: const DataprivacyModel())));

/// A notifier that manages the state of a Dataprivacy according to the event that is dispatched to it.
class DataprivacyNotifier extends StateNotifier<DataprivacyState> {
  DataprivacyNotifier(DataprivacyState state) : super(state);
}
