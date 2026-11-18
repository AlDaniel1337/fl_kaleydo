import 'package:kaleydo/app/shared/widgets/sinopsis_or_description_info_section.dart';
import 'package:kaleydo/app/shared/widgets/tags/tags_section.dart';
import 'package:material_ui/material_ui.dart';
import 'package:kaleydo/app/shared/widgets/scroll_wrapper.dart';
import 'package:kaleydo/app/modules/franchise_detail/presentation/views/widgets/components.index.dart';

class ViewLayout extends StatelessWidget {
  final List<String>? tags;
  final ScrollController? controller;
  final String? imagePath;
  final String? sinopsisOrDescription;
  final Widget wrapperWidget;
  final Widget? continueWidget;
  final Widget? imageWidget;

  const ViewLayout({
    super.key,
    required this.wrapperWidget,
    this.imagePath,
    this.continueWidget,
    this.imageWidget,
    this.controller,
    this.sinopsisOrDescription,
    this.tags,
  });
  
  @override
  Widget build(BuildContext context) {
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: ScrollWrapper(
        controller: controller,
        showScrollbar: false,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            //: Imagen de la franquicia
            if(imagePath != null && imageWidget == null)
            ItemCard(
              imagePath: imagePath!,
              continueWidget: continueWidget,
            ),
            if(imageWidget != null) 
            SizedBox(
              width: 280,
              height: 430,
              child: imageWidget!,
            ),
      
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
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
                    ],
                    
                    Expanded(child: wrapperWidget),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}