import 'package:material_ui/material_ui.dart';
import 'package:kaleydo/app/config/theme/app_colors.dart';
import 'package:kaleydo/app/modules/create_folder/data/datasources/folder_local_data_source.dart';
import 'package:kaleydo/app/modules/create_folder/data/repositories/folder_repository_impl.dart';
import 'package:kaleydo/app/modules/create_folder/domain/usecases/edit_folder_data_usecase.dart';
import 'package:kaleydo/app/modules/create_folder/domain/usecases/get_folder_data_usecase.dart';
import 'package:kaleydo/app/modules/create_folder/presentation/widgets/edit_folder/edit_folder_data_dialog.dart';

final _dataSource     = FolderLocalDataSource();
final _repository     = FolderRepositoryImpl(_dataSource);
final _editUseCase    = EditFolderDataUseCase(_repository);
final _getDataUseCase = GetFolderDataUseCase(_repository);

class EditFolderButton extends StatefulWidget {
  final String currentDirectoryPath;
  final VoidCallback? onUpdated;

  const EditFolderButton({
    super.key,
    required this.currentDirectoryPath,
    this.onUpdated,
  });

  @override
  State<EditFolderButton> createState() => _EditFolderButtonState();
}

class _EditFolderButtonState extends State<EditFolderButton> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: _isLoading
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.edit, color: AppColors.textSecondary),
      tooltip: 'Actualizar información',
      onPressed: _isLoading ? null : _handleEditPressed,
    );
  }

  Future<void> _handleEditPressed() async {
    setState(() => _isLoading = true);

    print('Handling edit pressed for folder: ${widget.currentDirectoryPath}');

    try {
      // Leer los datos actuales (info.txt y carpetas existentes)
      final initialData = await _getDataUseCase(widget.currentDirectoryPath);
      if (!mounted) return;

      // Soporta separadores '/' y '\' al extraer el nombre de la carpeta
      final currentFolderName = widget.currentDirectoryPath.split(RegExp(r'[/\\]')).last;

      // Abrir el diálogo con los datos precargados
      final result = await showDialog<bool>(
        context: context,
        builder: (context) => EditFolderDataDialog(
          parentDirectoryPath: widget.currentDirectoryPath,
          editFolderDataUseCase: _editUseCase,
          currentFolderName: currentFolderName,
          initialDetails: initialData.details,
          initialTags: initialData.tags,
          initialSubfolderOptions: initialData.subfolderOptions,
          initialExtraOptions: initialData.extraFolderOptions,
        ),
      );

      // Notificar si se guardaron cambios
      if (result == true && mounted) {
        widget.onUpdated?.call();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Información actualizada correctamente')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString().replaceAll('Exception: ', ''))),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
}