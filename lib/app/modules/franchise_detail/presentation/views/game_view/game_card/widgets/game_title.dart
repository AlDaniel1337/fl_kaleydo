import 'package:material_ui/material_ui.dart';
import 'package:kaleydo/app/config/theme/app_colors.dart';

class GameTitle extends StatelessWidget {

  final String title;
   
  const GameTitle({super.key, required this.title});
  
  @override
  Widget build(BuildContext context) {
    return  Text(
      title,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w700,
        fontSize: 14,
        letterSpacing: 0.5,
      ),
    );
  }
}

class GameSmallTitle extends StatelessWidget {

  final String title;
   
  const GameSmallTitle({super.key, required this.title});
  
  @override
  Widget build(BuildContext context) {
    return  Text(
      title,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w700,
        fontSize: 12,
        letterSpacing: 0.5,
      ),
    );
  }
}