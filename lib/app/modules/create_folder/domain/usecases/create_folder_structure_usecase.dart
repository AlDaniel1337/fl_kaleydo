import 'package:kaleydo/app/modules/create_folder/domain/entities/folder_option.dart';

import '../repositories/folder_repository.dart';
import 'folder_structure_builder.dart';

class CreateFolderStructureUseCase {
  final FolderRepository repository;
  final FolderStructureBuilder _builder;

  CreateFolderStructureUseCase(this.repository)
      : _builder = FolderStructureBuilder(repository);

  Future<void> call({
    required String parentPath,
    required String rootName,
    required List<FolderOption> subfolderNames,
    required List<FolderOption> extraFolderOptions,
    required String folderDetails,
    required String folderTags,
  }) async {
    final (isValid, errorMessage) = _validateRootFolderName(rootName);
    if (!isValid) {
      throw Exception(errorMessage);
    }

    final rootDirPath = '$parentPath/$rootName';

    if (!await repository.directoryExists(rootDirPath)) {
      await repository.createDirectory(rootDirPath);
    }

    for (final subfolder in subfolderNames) {
      await _builder.syncSubfolderStructure(
        rootDirPath: rootDirPath,
        subfolderName: subfolder.name,
        extraFolderOptions: extraFolderOptions,
        folderDetails: folderDetails,
        folderTags: folderTags,
      );
    }
  }

  /// Valida si el nombre de la carpeta raíz es válido en Windows.
  (bool, String) _validateRootFolderName(String name) {
    if (name.trim().isEmpty) {
      return (false, 'Ingresa un nombre para la carpeta raíz');
    }

    final invalidChars = RegExp(r'[<>:"/\\|?*]');
    if (invalidChars.hasMatch(name)) {
      return (false, 'El nombre contiene caracteres inválidos');
    }

    return (true, 'Nombre válido');
  }
}