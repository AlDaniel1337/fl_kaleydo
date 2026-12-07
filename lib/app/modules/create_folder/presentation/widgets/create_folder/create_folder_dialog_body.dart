import 'package:kaleydo/app/modules/create_folder/presentation/widgets/shared/folder_form_fields.dart';
import 'package:kaleydo/app/modules/create_folder/presentation/widgets/shared/subfolder_selection_list.dart';
import 'package:material_ui/material_ui.dart';
import '../../../domain/entities/folder_option.dart';
import '../shared/extra_folder_selection_list.dart';

class CreateFolderDialogBody extends StatelessWidget {
  final double columnWidth;
  final bool isCreating;
  final TextEditingController folderNameController;
  final TextEditingController detailsController;
  final TextEditingController tagsController;
  final List<FolderOption> subfolderOptions;
  final List<FolderOption> extraFolderOptions;
  final void Function(FolderOption option, bool value) onSubfolderChanged;
  final void Function(FolderOption option, bool value) onExtraFolderChanged;

  const CreateFolderDialogBody({
    super.key,
    required this.columnWidth,
    required this.isCreating,
    required this.folderNameController,
    required this.detailsController,
    required this.tagsController,
    required this.subfolderOptions,
    required this.extraFolderOptions,
    required this.onSubfolderChanged,
    required this.onExtraFolderChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //+ Columna Izquierda: Nombre de carpeta + Opciones de subcarpetas
        SizedBox(
          width: columnWidth,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: folderNameController,
                enabled: !isCreating,
                decoration: const InputDecoration(
                  labelText: 'Nombre de carpeta principal',
                  hintText: 'Ej: Contenido Nuevo',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
              ),
              const SizedBox(height: 16),
              const Text(
                'Selecciona las subcarpetas a incluir:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Flexible(
                child: SubfolderSelectionList(
                  options: subfolderOptions,
                  isEnabled: !isCreating,
                  onOptionChanged: onSubfolderChanged,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        //!+

        //+ Columna Derecha: Detalles, Etiquetas y Opciones Extra
        SizedBox(
          width: columnWidth,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FolderFormFields(
                detailsController: detailsController,
                tagsController: tagsController,
                isEnabled: !isCreating,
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
                  isEnabled: !isCreating,
                  onOptionChanged: onExtraFolderChanged,
                ),
              ),
            ],
          ),
        ),
        //!+
      ],
    );
  }
}