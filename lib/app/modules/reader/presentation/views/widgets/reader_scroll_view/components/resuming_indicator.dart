import 'package:material_ui/material_ui.dart';
import 'package:kaleydo/app/config/theme/app_colors.dart';

/// Indicador que se muestra mientras se reanuda la última página leída en el visor de desplazamiento.
class ResumingIndicator extends StatelessWidget {
   
  const ResumingIndicator({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background, 
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            const CircularProgressIndicator(
              color: AppColors.primaryAccent,
              strokeWidth: 4,
            ),
            const SizedBox(height: 16),
            
            Text(
              'Reanudando última página',
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),

          ],
        ),
      ),
    );
  }
}