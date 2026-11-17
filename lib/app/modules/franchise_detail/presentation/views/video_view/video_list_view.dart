import 'package:material_ui/material_ui.dart';
import 'package:kaleydo/app/config/theme/app_colors.dart';
import 'package:kaleydo/app/data/models/franchise_model.dart';
import 'package:kaleydo/app/modules/franchise_detail/presentation/views/widgets/components.index.dart';
import 'package:kaleydo/app/shared/shared_widgets.index.dart';

class VideoListView extends StatelessWidget {

  final ScrollController controller;
  final List<FranchiseItemModel> episodes;
  final Function(int) onEpisodeTap;
  final String? imagePath;
  final Widget? continueWidget;
  final List<String>? tags;
  final String? sinopsisOrDescription;
   
  const VideoListView({
    super.key, 
    required this.controller, 
    required this.episodes,
    required this.onEpisodeTap,
    this.imagePath,
    this.continueWidget,
    this.tags,
    this.sinopsisOrDescription,
  });
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: ScrollWrapper(
        controller: controller,
        showScrollbar: false,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
      
            if(imagePath != null)
            ItemCard(
              imagePath: imagePath!,
              continueWidget: continueWidget,
            ),
      
            Expanded(
              child: Column(
                children: [

                  //: Sinopsis
                  if (sinopsisOrDescription != null) ...[
                    SinopsisOrDescriptionSection(
                      sinopsisOrDescription: sinopsisOrDescription!
                    ),
                    const SizedBox(height: 10),
                  ],

                  //: Tags
                  if (tags != null) ...[
                    CustomTagsSection(tags: tags!),
                    const SizedBox(height: 10),
                  ],

                  //: Lista de episodios
                  Expanded(
                    child: ListView.builder(
                      primary: true,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      itemCount: episodes.length,
                      itemBuilder: (ctx, idx) => Card(
                        color: AppColors.cardBackground,
                        margin: const EdgeInsets.only(bottom: 8),
                    
                        child: ListTile(
                          leading: const Icon(Icons.play_circle_fill, color: AppColors.primaryAccent),
                          title: Text(episodes[idx].title, style: const TextStyle(color: AppColors.textPrimary)),
                          subtitle: Text(episodes[idx].seasonName ?? 'Anime',
                            style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                          trailing: const Icon(Icons.play_arrow_rounded, color: Colors.white),
                          onTap: () {
                            FocusManager.instance.primaryFocus?.unfocus();
                            onEpisodeTap(idx);
                          },
                        ),
                      ),
                    
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}