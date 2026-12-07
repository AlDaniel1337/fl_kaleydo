import 'package:material_ui/material_ui.dart';
import '../../../domain/entities/folder_option.dart';

class ExtraFolderSelectionList extends StatelessWidget {
  final List<FolderOption> options;
  final bool isEnabled;
  final void Function(FolderOption option, bool value) onOptionChanged;

  const ExtraFolderSelectionList({
    super.key,
    required this.options,
    required this.isEnabled,
    required this.onOptionChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      children: options.map((option) {
        final bool enabled = option.name == ExtraFolderNames.guia.name
            ? isEnabled
            : false;

        return CheckboxListTile(
          title: Text(option.name),
          value: option.isSelected,
          dense: true,
          enabled: enabled,
          onChanged: (bool? value) {
            onOptionChanged(option, value ?? false);
          },
        );
      }).toList(),
    );
  }
}