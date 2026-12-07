import '../../../domain/entities/folder_option.dart';

class FolderDialogHelper {
  const FolderDialogHelper._();

  /// Formatea el texto de etiquetas reemplazando saltos de línea y dobles espacios por comas
  static String formatTags(String rawValue) {
    return rawValue
        .replaceAll('\n', ', ')
        .replaceAll('  ', ', ')
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .join(', ');
  }

  /// Actualiza la selección de una subcarpeta y sincroniza sus carpetas extra dependientes
  static void toggleSubfolder({
    required FolderOption changedOption,
    required bool isSelected,
    required List<FolderOption> extraOptions,
  }) {
    changedOption.isSelected = isSelected;

    _syncExtraOption(
      changedOption: changedOption,
      triggerName: FolderNames.juego.name,
      targetExtraName: ExtraFolderNames.imagenes.name,
      isSelected: isSelected,
      extraOptions: extraOptions,
    );

    _syncExtraOption(
      changedOption: changedOption,
      triggerName: FolderNames.novelaVisual.name,
      targetExtraName: ExtraFolderNames.cgs.name,
      isSelected: isSelected,
      extraOptions: extraOptions,
    );
  }

  static void _syncExtraOption({
    required FolderOption changedOption,
    required String triggerName,
    required String targetExtraName,
    required bool isSelected,
    required List<FolderOption> extraOptions,
  }) {
    if (changedOption.name != triggerName) return;
    final index = extraOptions.indexWhere((opt) => opt.name == targetExtraName);
    if (index != -1) {
      extraOptions[index].isSelected = isSelected;
    }
  }

  /// Crea una copia mutable de las opciones combinando valores por defecto con iniciales
  static List<FolderOption> buildInitialOptions(
    List<dynamic> defaults, [
    List<FolderOption>? initial,
  ]) {
    return defaults.map((e) {
      final existing = initial?.where((opt) => opt.name == e.name).firstOrNull;
      return FolderOption(
        name: e.name,
        isSelected: existing?.isSelected ?? e.isSelected,
      );
    }).toList();
  }
}