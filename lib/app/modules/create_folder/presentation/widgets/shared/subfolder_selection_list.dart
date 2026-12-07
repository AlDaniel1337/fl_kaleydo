import 'package:material_ui/material_ui.dart';
import '../../../domain/entities/folder_option.dart';

class SubfolderSelectionList extends StatelessWidget {
  final List<FolderOption> options;
  final bool isEnabled;
  final void Function(FolderOption option, bool value) onOptionChanged;

  const SubfolderSelectionList({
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
        return CheckboxListTile(
          title: Text(option.name),
          value: option.isSelected,
          dense: true,
          enabled: isEnabled,
          onChanged: (bool? value) {
            onOptionChanged(option, value ?? false);
          },
        );
      }).toList(),
    );
  }
}