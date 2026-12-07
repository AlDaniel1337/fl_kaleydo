import 'package:kaleydo/app/modules/create_folder/domain/entities/folder_option.dart';

import '../repositories/folder_repository.dart';
import 'folder_structure_builder.dart';

class EditFolderDataUseCase {
  final FolderRepository repository;
  final FolderStructureBuilder _builder;

  EditFolderDataUseCase(this.repository)
      : _builder = FolderStructureBuilder(repository);

  Future<void> call({
    required String folderPath,
    required List<FolderOption> subfolderNames,
    required List<FolderOption> extraFolderOptions,
    required String folderDetails,
    required String folderTags,
  }) async {
    if (!await repository.directoryExists(folderPath)) {
      throw Exception('La carpeta seleccionada ya no existe');
    }

    if (subfolderNames.isEmpty) {
      throw Exception('Debes seleccionar al menos una subcarpeta');
    }

    for (final subfolder in subfolderNames) {
      await _builder.syncSubfolderStructure(
        rootDirPath: folderPath,
        subfolderName: subfolder.name,
        extraFolderOptions: extraFolderOptions,
        folderDetails: folderDetails,
        folderTags: folderTags,
      );
    }
  }
}