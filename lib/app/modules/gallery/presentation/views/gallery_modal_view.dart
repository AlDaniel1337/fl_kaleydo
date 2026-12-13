import 'package:material_ui/material_ui.dart';
import 'package:kaleydo/app/modules/gallery/presentation/widgets/gallery_modal_dialog/gallery_modal_dialog.dart';

void openGalleryModal({
  required BuildContext context,
  required List<String> imageUrls,
  bool useMangaMode = false,
}) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return GalleryModalDialog(
        imageUrls: imageUrls,
        useMangaMode: useMangaMode,
      );
    },
  );
}