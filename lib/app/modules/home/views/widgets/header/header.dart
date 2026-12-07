import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:kaleydo/app/config/theme/app_colors.dart';
import 'package:kaleydo/app/modules/create_folder/presentation/widgets/create_folder/create_folder_button.dart';
import 'package:kaleydo/app/modules/home/controllers/home_controller.dart';
import 'package:kaleydo/app/modules/home/views/widgets/header/components/tab_button.dart';
import 'package:kaleydo/app/modules/home/views/widgets/storage_inspector_dialog/storage_inspector_dialog.dart';
import 'package:kaleydo/app/modules/settings/presentation/widgets/show_config_modal_btn.dart';
import 'components/global_search_bar.dart';
import 'components/header_title.dart';

/// Widget que representa el encabezado de la aplicación Kaleydo. Contiene el título, el selector de pestañas, la barra de búsqueda y los botones de acción.
class KaleydoHeader extends GetView<HomeController> {

  final String title;

  const KaleydoHeader({super.key, this.title = "Kaleydo"});

  @override
  Widget build(BuildContext context) {

    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Row(
        children: [

          //: Título Logo
          HeaderTitle(
            title: title,
          ),
          const SizedBox(width: 40),

          //: Selector de Pestañas (Todo / Favoritos / Aleatorio)
          Obx(() => Row(
            children: [
              _buildTabButton('Todo', ViewTab.todo),
              const SizedBox(width: 20),
              _buildTabButton('En Proceso', ViewTab.inProcess),
              const SizedBox(width: 20),
              _buildTabButton('Favoritos', ViewTab.favoritos),
              const SizedBox(width: 20),
              _buildTabButton('Aleatorio', ViewTab.random),
            ],
          )),

          const Spacer(),

          //: Barra de Búsqueda Global
          GlobalSearchBar(
            onChanged: (val) => controller.searchQuery.value = val,
          ),
          const SizedBox(width: 16),

          //: Botón: Crear nueva carpeta en la carpeta actual
          Obx(() => controller.currentDirectoryPath.isNotEmpty
            ? CreateFolderButton(currentDirectoryPath: controller.currentDirectoryPath)
            : const SizedBox.shrink(),
          ),

          //: Botón: Cargar de nuevo (Refresh)
          IconButton(
            icon: const Icon(Icons.refresh_outlined, color: AppColors.textSecondary),
            tooltip: 'Cargar de nuevo',
            onPressed: controller.scanLibrary,
          ),

          //: Ajustes
          ShowConfigModalBtn(),

          IconButton(
            icon: const Icon(Icons.storage_rounded, color: Colors.white70),
            tooltip: 'Gestionar Almacenamiento',
            onPressed: () => showStorageInspectorModal(context),
          ),
        ],
      ),
    );
  }



  ///: Construye un botón de pestaña para el encabezado.
  Widget _buildTabButton(String label, ViewTab tab) {
    final isSelected = controller.selectedTab.value == tab;
    return TabButton(
      label: label, 
      isSelected: isSelected, 
      onTap: () {
        if (tab == ViewTab.random) {
          controller.selectTab(tab);
          controller.loadRandomItems();
        } else {
          controller.selectTab(tab);
        }
      }
    );
  }
}