import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:kaleydo/app/config/theme/app_colors.dart';

/// Muestra el modal de configuración de la aplicación.
void showConfigModal({
  required BuildContext context,
  required Future<void> Function() selectRootDirectory,
  required String currentRootDirectory,
}) {
  
  Get.dialog(
    PopScope(
      onPopInvokedWithResult: (didPop, result) {
        // Lógica opcional al cerrar el modal
      },
      child: Dialog(
        backgroundColor: AppColors.cardBackground,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Container(
          width: MediaQuery.of(context).size.width * 0.7,
          height: MediaQuery.of(context).size.height * 0.8,
          padding: const EdgeInsets.all(20),
          child: _ConfigView(
            selectRootDirectory: selectRootDirectory,
            currentRootDirectory: currentRootDirectory,
          ),
        ),
      ),
    ),
  );
}

//: VISTA PRINCIPAL DE CONFIGURACIÓN
class _ConfigView extends StatefulWidget {
  const _ConfigView({
    required this.selectRootDirectory,
    required this.currentRootDirectory,
  });

  final Future<void> Function() selectRootDirectory;
  final String currentRootDirectory;

  @override
  State<_ConfigView> createState() => _ConfigViewState();
}

class _ConfigViewState extends State<_ConfigView> {
  // Variables de estado ficticias (Reemplazar con un ConfigController de GetX)

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //: CABECERA
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Row(
              children: [
                Icon(Icons.settings, color: Colors.white, size: 24),
                SizedBox(width: 10),
                Text(
                  'Configuración',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            IconButton(
              onPressed: () => Get.back(),
              icon: const Icon(Icons.close, color: Colors.white70),
              tooltip: 'Cerrar',
            ),
          ],
        ),
        const Divider(color: AppColors.cardBorder),
        const SizedBox(height: 8),

        //: CUERPO DE OPCIONES (CONTENIDO FICTICIO)
        Expanded(
          child: ListView(
            children: [
              _buildSectionTitle('General'),
              
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text(
                  'Seleccionar carpeta raíz',
                  style: TextStyle(color: Colors.white, fontSize: 15),
                ),
                subtitle: Text(
                  'Ruta actual: ${widget.currentRootDirectory}',
                  style: const TextStyle(color: Colors.white54, fontSize: 12),
                ),
                
                trailing: OutlinedButton.icon(
                  onPressed: () => widget.selectRootDirectory(),
                  icon: const Icon(Icons.folder_open_rounded, size: 16),
                  label: const Text('Seleccionar'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white70,
                    side: const BorderSide(color: AppColors.cardBorder),
                  ),
                ),
              ),

              const SizedBox(height: 16),
              _buildSectionTitle('Acerca de'),
              const ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'Versión de la aplicación',
                  style: TextStyle(color: Colors.white, fontSize: 15),
                ),
                trailing: Text(
                  'v1.0.0-beta',
                  style: TextStyle(color: Colors.white54, fontSize: 13),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),
        const Divider(color: AppColors.cardBorder),

        //: FOOTER
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(
              onPressed: () => Get.back(),
              child: const Text(
                'Cancelar',
                style: TextStyle(color: Colors.white70),
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: () {
                // Aquí irá la lógica para guardar preferencias
                Get.back();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Guardar cambios'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          color: Colors.blueAccent,
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.1,
        ),
      ),
    );
  }
}