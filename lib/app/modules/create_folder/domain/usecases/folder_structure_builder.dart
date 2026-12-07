import 'dart:io';

import 'package:kaleydo/app/core/constants/valid_folder_names_constants.dart';
import 'package:kaleydo/app/modules/create_folder/domain/entities/folder_option.dart';

import '../repositories/folder_repository.dart';

class FolderStructureBuilder {
  final FolderRepository repository;

  const FolderStructureBuilder(this.repository);

  /// Crea o actualiza una subcarpeta, su carpeta "extra", sus subcarpetas extra y su "info.txt"
  Future<void> syncSubfolderStructure({
    required String rootDirPath,
    required String subfolderName,
    required List<FolderOption> extraFolderOptions,
    required String folderDetails,
    required String folderTags,
  }) async {
    final subDirPath = '$rootDirPath/$subfolderName';
    final extraSubDirPath = '$subDirPath/extra';

    if (!await repository.directoryExists(subDirPath)) {
      await repository.createDirectory(subDirPath);
    }

    if (!await repository.directoryExists(extraSubDirPath)) {
      await repository.createDirectory(extraSubDirPath);
    }

    await _createExtraSubfolders(
      subfolderName: subfolderName,
      extraSubDirPath: extraSubDirPath,
      extraFolderOptions: extraFolderOptions,
    );

    await writeInfoArchive(
      path: '$extraSubDirPath/info.txt',
      details: folderDetails,
      tags: folderTags,
    );
  }

  Future<void> _createExtraSubfolders({
    required String subfolderName,
    required String extraSubDirPath,
    required List<FolderOption> extraFolderOptions,
  }) async {
    final lowerName = subfolderName.toLowerCase();

    // 1. Carpeta "cgs" (solo para Novelas Visuales)
    if (ValidFolderNamesConstants.validVisualNovelsFolders.contains(lowerName) &&
        _isExtraSelected(extraFolderOptions, ExtraFolderNames.cgs.name)) {
      await _ensureDirectory('$extraSubDirPath/cgs');
    }

    // 2. Carpeta "imagenes" (solo para Juegos)
    if (ValidFolderNamesConstants.validGamesFolders.contains(lowerName) &&
        _isExtraSelected(extraFolderOptions, ExtraFolderNames.imagenes.name)) {
      await _ensureDirectory('$extraSubDirPath/imagenes');
    }

    // 3. Carpeta "guia" (aplica si está marcada en extraFolderOptions)
    if (_isExtraSelected(extraFolderOptions, ExtraFolderNames.guia.name)) {
      await _ensureDirectory('$extraSubDirPath/guia');
    }
  }

  bool _isExtraSelected(List<FolderOption> options, String name) {
    return options.any((opt) => opt.name == name && opt.isSelected);
  }

  Future<void> _ensureDirectory(String path) async {
    if (!await repository.directoryExists(path)) {
      await repository.createDirectory(path);
    }
  }

  /// Crea o sobrescribe el archivo "info.txt" con los detalles y etiquetas
  Future<void> writeInfoArchive({
    required String path,
    required String details,
    required String tags,
  }) async {
    if (!await repository.fileExists(path)) {
      await repository.createFile(path);
    }

    final file = File(path);
    await file.writeAsString(
      '$details\n'
      '---\n'
      '$tags',
      mode: FileMode.write,
    );
  }
}