import 'package:flutter/material.dart';
import 'package:kaleydo/app/config/theme/app_colors.dart';
import 'package:kaleydo/app/modules/franchise_detail/presentation/views/game_view/game_card/widgets/game_cover_image.dart';

class ItemCard extends StatelessWidget {
  final String imagePath;

  const ItemCard({
    super.key,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    const double cardBorderRadius = 18.0;
    const double innerImageBorderRadius = 12.0;

    return Container(
      padding: const EdgeInsets.all(8),
      
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(cardBorderRadius),
      ),
    
      child: GameCoverImage(
        coverPath: imagePath,
        innerImageBorderRadius: innerImageBorderRadius,
      ),
    );
  }
}