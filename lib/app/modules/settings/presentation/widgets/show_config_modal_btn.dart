import 'package:material_ui/material_ui.dart';
import 'package:kaleydo/app/modules/settings/presentation/dialogs/config_dialog.dart';
import 'package:kaleydo/app/config/theme/app_colors.dart';
import 'package:kaleydo/app/modules/settings/controllers/config_controller.dart';
import 'package:get/get.dart';

class ShowConfigModalBtn extends StatelessWidget {

   
  const ShowConfigModalBtn({super.key});
  
  @override
  Widget build(BuildContext context) {
    
    final configController = Get.find<ConfigController>();
    
    return  IconButton(
      icon: const Icon(Icons.settings_outlined, color: AppColors.textSecondary),
      tooltip: 'Configuración',
      onPressed: () => showConfigModal(
        context: context,
        selectRootDirectory: configController.selectRootDirectory,
        currentRootDirectory: configController.rootPath,
      ),
    );
  }
}