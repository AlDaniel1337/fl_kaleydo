import 'package:material_ui/material_ui.dart';
import 'package:kaleydo/app/config/theme/app_colors.dart';

class ResumeBanner extends StatelessWidget {
  final String title;
  final VoidCallback onResume;

  const ResumeBanner({
    super.key,
    required this.title,
    required this.onResume,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.cardBackground.withAlpha(225),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      clipBehavior: Clip.antiAlias, // Para que el ripple del InkWell respete el borde redondeado
      
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(
          color: AppColors.primaryAccent.withValues(alpha: 0.4),
        ),
      ),

      child: InkWell(
        onTap: () {
          FocusManager.instance.primaryFocus?.unfocus();
          onResume();
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: [
              const Icon(
                Icons.play_circle_filled_rounded,
                color: AppColors.primaryAccent,
                size: 28,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Continuar',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      title,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}