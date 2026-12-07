import 'package:kaleydo/app/modules/create_folder/presentation/widgets/shared/folder_form_fields.dart';
import 'package:kaleydo/app/modules/create_folder/presentation/widgets/shared/subfolder_selection_list.dart';
import 'package:material_ui/material_ui.dart';
import '../../../domain/entities/folder_option.dart';
import '../shared/extra_folder_selection_list.dart';

class EditFolderDialogBody extends StatelessWidget {
  final double columnWidth;
  final bool isUpdating;
  final List<FolderOption> subfolderOptions;
  final List<FolderOption> extraFolderOptions;
  final TextEditingController detailsController;
  final TextEditingController tagsController;
  final void Function(FolderOption option, bool value) onSubfolderChanged;
  final void Function(FolderOption option, bool value) onExtraFolderChanged;

  const EditFolderDialogBody({
    super.key,
    required this.columnWidth,
    required this.isUpdating,
    required this.subfolderOptions,
    required this.extraFolderOptions,
    required this.detailsController,
    required this.tagsController,
    required this.onSubfolderChanged,
    required this.onExtraFolderChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: columnWidth,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Selecciona las subcarpetas a incluir:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Flexible(
                child: SubfolderSelectionList(
                  options: subfolderOptions,
                  isEnabled: !isUpdating,
                  onOptionChanged: onSubfolderChanged,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        SizedBox(
          width: columnWidth,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FolderFormFields(
                detailsController: detailsController,
                tagsController: tagsController,
                isEnabled: !isUpdating,
              ),
              const SizedBox(height: 16),
              const Text(
                'Selecciona el contenido de la carpeta "extra":',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Flexible(
                child: ExtraFolderSelectionList(
                  options: extraFolderOptions,
                  isEnabled: !isUpdating,
                  onOptionChanged: onExtraFolderChanged,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}