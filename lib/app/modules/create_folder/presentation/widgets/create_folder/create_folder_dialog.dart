import 'package:material_ui/material_ui.dart';
import '../../../domain/entities/folder_option.dart';
import '../../../domain/usecases/create_folder_structure_usecase.dart';
import 'create_folder_dialog_body.dart';
import '../shared/folder_dialog_helper.dart';

class CreateFolderDialog extends StatefulWidget {
  final String parentDirectoryPath;
  final CreateFolderStructureUseCase createFolderUseCase;

  const CreateFolderDialog({
    super.key,
    required this.parentDirectoryPath,
    required this.createFolderUseCase,
  });

  @override
  State<CreateFolderDialog> createState() => _CreateFolderDialogState();
}

class _CreateFolderDialogState extends State<CreateFolderDialog> {
  final TextEditingController _folderNameController = TextEditingController();
  final TextEditingController _folderDetailsController = TextEditingController();
  final TextEditingController _folderTagsController = TextEditingController();

  late final List<FolderOption> _subfolderOptions =
      FolderDialogHelper.buildInitialOptions(FolderNames.values);

  late final List<FolderOption> _extraFolderOptions =
      FolderDialogHelper.buildInitialOptions(ExtraFolderNames.values);

  bool _isCreating = false;

  @override
  void dispose() {
    _folderNameController.dispose();
    _folderDetailsController.dispose();
    _folderTagsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dialogWidth = MediaQuery.of(context).size.width * 0.25;

    return AlertDialog(
      title: const Text('Crear estructura de carpetas'),
      content: CreateFolderDialogBody(
        columnWidth: dialogWidth,
        isCreating: _isCreating,
        folderNameController: _folderNameController,
        detailsController: _folderDetailsController,
        tagsController: _folderTagsController,
        subfolderOptions: _subfolderOptions,
        extraFolderOptions: _extraFolderOptions,
        onSubfolderChanged: _onSubfolderChanged,
        onExtraFolderChanged: (opt, val) => setState(() => opt.isSelected = val),
      ),
      actions: [
        TextButton(
          onPressed: _isCreating ? null : () => Navigator.of(context).pop(false),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: _isCreating ? null : _createStructure,
          child: _isCreating
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Crear carpeta(s)'),
        ),
      ],
    );
  }

  void _onSubfolderChanged(FolderOption option, bool value) {
    setState(() {
      FolderDialogHelper.toggleSubfolder(
        changedOption: option,
        isSelected: value,
        extraOptions: _extraFolderOptions,
      );
    });
  }

  Future<void> _createStructure() async {
    if (_subfolderOptions.every((opt) => !opt.isSelected)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Debes seleccionar al menos una subcarpeta')),
        );
      }
      return;
    }

    _folderTagsController.text = FolderDialogHelper.formatTags(_folderTagsController.text);
    setState(() => _isCreating = true);

    try {
      final selectedNames = _subfolderOptions.where((opt) => opt.isSelected).toList();

      await widget.createFolderUseCase(
        parentPath: widget.parentDirectoryPath,
        rootName: _folderNameController.text,
        subfolderNames: selectedNames,
        folderDetails: _folderDetailsController.text,
        folderTags: _folderTagsController.text,
        extraFolderOptions: _extraFolderOptions,
      );

      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString().replaceAll('Exception: ', ''))),
        );
      }
    } finally {
      if (mounted) setState(() => _isCreating = false);
    }
  }
}