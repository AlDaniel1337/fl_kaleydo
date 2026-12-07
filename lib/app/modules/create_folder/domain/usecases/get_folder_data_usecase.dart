import 'dart:io';

import 'package:kaleydo/app/modules/create_folder/domain/entities/folder_initial_data.dart';
import 'package:kaleydo/app/modules/create_folder/domain/entities/folder_option.dart';

import '../repositories/folder_repository.dart';

class GetFolderDataUseCase {
  final FolderRepository repository;

  GetFolderDataUseCase(this.repository);

  Future<FolderInitialData> call(String folderPath) async {
    
    // Verificar que la carpeta principal exista antes de continuar
    if (!await repository.directoryExists(folderPath)) {
      throw Exception('La carpeta seleccionada no existe');
    }

    //: Detectar subcarpetas existentes
    final subfolderOptions = <FolderOption>[];
    for (final option in FolderNames.values) {      
      final subDirPath = '$folderPath/${option.name}';
      final exists = await repository.directoryExists(subDirPath);
      subfolderOptions.add(FolderOption(name: option.name, isSelected: exists));
    }

    //: Detectar carpetas "extra" existentes en las subcarpetas activas
    bool hasCgs = false;
    bool hasImagenes = false;
    bool hasGuia = false;
    String? infoFilePath;

    //: Iterar sobre subcarpetas activas para detectar carpetas "extra" y archivo info.txt
    for (final sub in subfolderOptions.where((s) => s.isSelected)) {
      final extraPath = '$folderPath/${sub.name}/extra';
      if (!await repository.directoryExists(extraPath)) continue;

      if (await repository.directoryExists('$extraPath/cgs')) hasCgs = true;
      if (await repository.directoryExists('$extraPath/imagenes')) hasImagenes = true;
      if (await repository.directoryExists('$extraPath/guia')) hasGuia = true;

      // Toma el primer info.txt válido que encuentre
      final candidateInfo = '$extraPath/info.txt';
      if (infoFilePath == null && await repository.fileExists(candidateInfo)) {
        infoFilePath = candidateInfo;
      }
    }

    final extraFolderOptions = ExtraFolderNames.values.map((e) {
      bool isSelected = e.isSelected;
      if (e.name == ExtraFolderNames.cgs.name) isSelected = hasCgs;
      if (e.name == ExtraFolderNames.imagenes.name) isSelected = hasImagenes;
      if (e.name == ExtraFolderNames.guia.name) isSelected = hasGuia;

      return FolderOption(name: e.name, isSelected: isSelected);
    }).toList();

    // 3. Leer detalles y etiquetas desde info.txt
    final (details, tags) = await _readInfoFile(infoFilePath);

    return FolderInitialData(
      details: details,
      tags: tags,
      subfolderOptions: subfolderOptions,
      extraFolderOptions: extraFolderOptions,
    );
  }

  /// Lee el archivo info.txt y separa la descripción de las etiquetas mediante '---'
  Future<(String, String)> _readInfoFile(String? path) async {
    if (path == null) return ('', '');

    final file = File(path);
    if (!await file.exists()) return ('', '');

    final content = await file.readAsString();

    // Separar String en detalles y etiquetas mediante '---'
    final separatedText = content.split('---');

    if (separatedText.length < 2) {
      return (content.trim(), '');
    }

    final details = separatedText[0].trim();
    final tags = separatedText[1].trim();
    return (details, tags);
  }
}