import 'folder_option.dart';

class FolderInitialData {
  final String details;
  final String tags;
  final List<FolderOption> subfolderOptions;
  final List<FolderOption> extraFolderOptions;

  const FolderInitialData({
    required this.details,
    required this.tags,
    required this.subfolderOptions,
    required this.extraFolderOptions,
  });
}