import 'dart:io';

import 'package:kaleydo/app/core/constants/valid_folder_names_constants.dart';
import 'package:kaleydo/app/modules/create_folder/domain/entities/folder_option.dart';

import '../repositories/folder_repository.dart';

class CreateFolderStructureUseCase {
  final FolderRepository repository;

  CreateFolderStructureUseCase(this.repository);

  Future<void> call({
    required String parentPath,
    required String rootName,
    required List<FolderOption> subfolderNames,
    required List<FolderOption> extraFolderOptions,
    required String folderDetails,
    required String folderTags,
  }) async {

    var (isValid, errorMessage) = isRootFolderNameValid(rootName);
    if (!isValid) {
      throw Exception(errorMessage);
    }

    //: Root path
    final rootDirPath   = '$parentPath/$rootName';

    //: Crear la carpeta raíz si no existe
    if (!await repository.directoryExists(rootDirPath)) {
      await repository.createDirectory(rootDirPath);
    }

    //: Crear las subcarpetas dentro de la carpeta raíz si no existen
    for (final subfolder in subfolderNames) {

      final subDirPath = '$rootDirPath/${subfolder.name}';
      final extraSubDirPath = '$subDirPath/extra';

      if (!await repository.directoryExists(subDirPath)) {
        await repository.createDirectory(subDirPath);
          
        //: Crear la carpeta "extra" si no existe
        // Juntar todas las opciones de subcarpetas dentro de "extra"
        if (!await repository.directoryExists(extraSubDirPath)) {
          await repository.createDirectory(extraSubDirPath);
          
          await createCgsFolder(
            subfolderName: subfolder.name,
            extraSubDirPath: extraSubDirPath,
            extraFolderOptions: extraFolderOptions,
          );
          
          await createImagesFolder(
            subfolderName: subfolder.name,
            extraSubDirPath: extraSubDirPath,
            extraFolderOptions: extraFolderOptions,
          );

          await createInfoArchive(
            path: '$extraSubDirPath/info.txt',
            details: folderDetails,
            tags: folderTags,
          );
        }
      }
    }
  }



  /// Crear la carpeta "cgs" dentro de "extra" si:
  /// - La opción está activada
  /// - Se trata de la subcarpeta "Novela(s) Visual(es)" dentro de "extra"
  Future<void> createCgsFolder({
    required String subfolderName,
    required String extraSubDirPath,
    required List<FolderOption> extraFolderOptions,
  }) async {


    final lowerSubfolderName = subfolderName.toLowerCase();
    if (ValidFolderNamesConstants.validVisualNovelsFolders.contains(lowerSubfolderName)) {

      final cgsSubDirPath = '$extraSubDirPath/cgs';
      if (extraFolderOptions.any((opt) => opt.name == 'CGs' && opt.isSelected) && !await repository.directoryExists(cgsSubDirPath)) {
        await repository.createDirectory(cgsSubDirPath);
      }
      
    }
  }
  
  
  
  /// Crear la carpeta "images" dentro de "extra" si:
  /// - La opción está activada
  /// - Se trata de la subcarpeta "Juegos" dentro de "extra"
  Future<void> createImagesFolder({
    required String subfolderName,
    required String extraSubDirPath,
    required List<FolderOption> extraFolderOptions,
  }) async {
    final lowerSubfolderName = subfolderName.toLowerCase();
    if (ValidFolderNamesConstants.validGamesFolders.contains(lowerSubfolderName)) {

      final imagesSubDirPath = '$extraSubDirPath/imagenes';
      if (extraFolderOptions.any((opt) => opt.name == 'Imagenes' && opt.isSelected) && 
          !await repository.directoryExists(imagesSubDirPath)) {
        await repository.createDirectory(imagesSubDirPath);
      }

    }
  }



  /// Crear archivo "info.txt" dentro de "extra" si no existe
  Future<void> createInfoArchive({
    required String path,
    required String details,
    required String tags,
  }) async {

    if (!await repository.fileExists(path)) {
      await repository.createFile(path);
    }

    //: Agrega la información inicial al archivo "info.txt"
    if (await repository.fileExists(path)) {
      final file = File(path);
      await file.writeAsString(
        '$details\n'
        '---\n'
        '$tags',
      mode: FileMode.write
      );
    }
  }



  /// Valida si el nombre de la carpeta raíz es válido en Windows.
  (bool, String) isRootFolderNameValid(String name) {
   
    if(name.trim().isEmpty){
      return (false, 'Ingresa un nombre para la carpeta raíz');
    }

    final invalidChars = RegExp(r'[<>:"/\\|?*]');
    if(invalidChars.hasMatch(name)) {
      return (false, 'El nombre contiene caracteres inválidos');
    }

    return (true, 'Nombre válido');
  }

}