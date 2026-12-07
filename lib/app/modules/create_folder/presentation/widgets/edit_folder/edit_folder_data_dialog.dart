import 'package:material_ui/material_ui.dart';
import '../../../domain/entities/folder_option.dart';
import '../../../domain/usecases/edit_folder_data_usecase.dart';
import 'edit_folder_dialog_body.dart';
import '../shared/folder_dialog_helper.dart';

class EditFolderDataDialog extends StatefulWidget {
  final String parentDirectoryPath;
  final EditFolderDataUseCase editFolderDataUseCase;
  final String currentFolderName;
  final String initialDetails;
  final String initialTags;
  final List<FolderOption>? initialSubfolderOptions;
  final List<FolderOption>? initialExtraOptions;

  const EditFolderDataDialog({
    super.key,
    required this.parentDirectoryPath,
    required this.editFolderDataUseCase,
    required this.currentFolderName,
    this.initialDetails = '',
    this.initialTags = '',
    this.initialSubfolderOptions,
    this.initialExtraOptions,
  });

  @override
  State<EditFolderDataDialog> createState() => _EditFolderDataDialogState();
}

class _EditFolderDataDialogState extends State<EditFolderDataDialog> {
  late final TextEditingController _detailsController;
  late final TextEditingController _tagsController;
  late final List<FolderOption> _subfolderOptions;
  late final List<FolderOption> _extraFolderOptions;

  bool _isUpdating = false;

  @override
  void initState() {
    super.initState();
    _detailsController = TextEditingController(text: widget.initialDetails);
    _tagsController = TextEditingController(text: widget.initialTags);

    _subfolderOptions = FolderDialogHelper.buildInitialOptions(
      FolderNames.values,
      widget.initialSubfolderOptions,
    );
    _extraFolderOptions = FolderDialogHelper.buildInitialOptions(
      ExtraFolderNames.values,
      widget.initialExtraOptions,
    );
  }

  @override
  void dispose() {
    _detailsController.dispose();
    _tagsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dialogWidth = MediaQuery.of(context).size.width * 0.25;

    return AlertDialog(
      title: Text('Editar: ${widget.currentFolderName}'),
      content: EditFolderDialogBody(
        columnWidth: dialogWidth,
        isUpdating: _isUpdating,
        subfolderOptions: _subfolderOptions,
        extraFolderOptions: _extraFolderOptions,
        detailsController: _detailsController,
        tagsController: _tagsController,
        onSubfolderChanged: _onSubfolderChanged,
        onExtraFolderChanged: (opt, val) => setState(() => opt.isSelected = val),
      ),
      actions: [
        TextButton(
          onPressed: _isUpdating ? null : () => Navigator.of(context).pop(false),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: _isUpdating ? null : _updateFolderData,
          child: _isUpdating
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Actualizar'),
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

  Future<void> _updateFolderData() async {
    if (_subfolderOptions.every((opt) => !opt.isSelected)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Debes seleccionar al menos una subcarpeta')),
        );
      }
      return;
    }

    _tagsController.text = FolderDialogHelper.formatTags(_tagsController.text);
    setState(() => _isUpdating = true);

    try {
      final selectedNames = _subfolderOptions.where((opt) => opt.isSelected).toList();
      await widget.editFolderDataUseCase(
        folderPath: widget.parentDirectoryPath,
        // subfolderNames: selectedNames,
        folderDetails: _detailsController.text,
        folderTags: _tagsController.text,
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
      if (mounted) setState(() => _isUpdating = false);
    }
  }
}