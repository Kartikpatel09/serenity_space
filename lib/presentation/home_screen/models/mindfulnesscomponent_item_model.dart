import '../../../core/app_export.dart';

/// This class is used in the [mindfulnesscomponent_item_widget] screen.
class MindfulnesscomponentItemModel {
  MindfulnesscomponentItemModel({
    this.image,
    this.text,
    this.thumbsUpImage,
    this.id,
  }) {
    image = image ?? ImageConstant.img29265421;
    text = text ?? "Mindfulness";
    thumbsUpImage = thumbsUpImage ?? ImageConstant.imgThumbsUp;
    id = id ?? "";
  }

  String? image;

  String? text;

  String? thumbsUpImage;

  String? id;
}
