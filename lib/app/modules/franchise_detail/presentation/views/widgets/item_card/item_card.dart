import 'package:material_ui/material_ui.dart';
import 'package:kaleydo/app/config/theme/app_colors.dart';
import 'package:kaleydo/app/modules/franchise_detail/presentation/views/game_view/game_card/widgets/game_cover_image.dart';

class ItemCard extends StatelessWidget {
  final String imagePath;
  final Widget? continueWidget;

  const ItemCard({
    super.key,
    required this.imagePath,
    this.continueWidget,
  });

  @override
  Widget build(BuildContext context) {
    const double cardBorderRadius = 18.0;
    const double innerImageBorderRadius = 12.0;

    return Container(
      padding: const EdgeInsets.all(8),
      width: 280,
      height: 430,
      
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(cardBorderRadius),
      ),
    
      child: Stack(
        children: [
          GameCoverImage(
            coverPath: imagePath,
            innerImageBorderRadius: innerImageBorderRadius,
          ),
          if (continueWidget != null)
            Positioned(
              bottom: 0,
              right: 0,
              left: 0,
              child: continueWidget!,
            ),
        ],
      ),
    );
  }
}