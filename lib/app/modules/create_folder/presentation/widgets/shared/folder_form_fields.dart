import 'package:kaleydo/app/modules/create_folder/presentation/widgets/shared/folder_dialog_helper.dart';
import 'package:material_ui/material_ui.dart';

class FolderFormFields extends StatefulWidget {
  final TextEditingController detailsController;
  final TextEditingController tagsController;
  final bool isEnabled;

  const FolderFormFields({
    super.key,
    required this.detailsController,
    required this.tagsController,
    required this.isEnabled,
  });

  @override
  State<FolderFormFields> createState() => _FolderFormFieldsState();
}

class _FolderFormFieldsState extends State<FolderFormFields> {
  final FocusNode _tagsFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _tagsFocusNode.addListener(() {
      if (!_tagsFocusNode.hasFocus) {
        onEtiquetaChanged(widget.tagsController.text);
      }
    });
  }

  @override
  void dispose() {
    _tagsFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextField(
          controller: widget.detailsController,
          enabled: widget.isEnabled,
          decoration: const InputDecoration(
            labelText: 'Sinopsis, Descripción y/o Detalles',
            hintText: 'Ej: Contenido de la carpeta',
            border: OutlineInputBorder(),
          ),
          maxLines: 4,
        ),
        const SizedBox(height: 16),
        TextField(
          controller: widget.tagsController,
          focusNode: _tagsFocusNode,
          enabled: widget.isEnabled,
          decoration: const InputDecoration(
            labelText: 'Etiquetas (separadas por comas)',
            hintText: 'Ej: Etiqueta1, Etiqueta2, etc.',
            border: OutlineInputBorder(),
          ),
          maxLines: 3,
          onEditingComplete: () {
            onEtiquetaChanged(widget.tagsController.text);
            _tagsFocusNode.unfocus();
          },
        ),
      ],
    );
  }

  void onEtiquetaChanged(String value) {
    final formatted = FolderDialogHelper.formatTags(value);
    if (widget.tagsController.text != formatted) {
      widget.tagsController.text = formatted;
    }
  }
}