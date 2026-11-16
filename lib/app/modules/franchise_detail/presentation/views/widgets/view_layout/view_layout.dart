import 'package:material_ui/material_ui.dart';
import 'package:kaleydo/app/shared/widgets/scroll_wrapper.dart';
import 'package:kaleydo/app/modules/franchise_detail/presentation/views/widgets/components.index.dart';

class ViewLayout extends StatelessWidget {
  final Widget wrapperWidget;
  final String? imagePath;
  final Widget? continueWidget;
  final ScrollController? controller;

  const ViewLayout({
    super.key,
    required this.wrapperWidget,
    this.imagePath,
    this.continueWidget,
    this.controller,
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
      
            if(imagePath != null)
            ItemCard(
              imagePath: imagePath!,
              continueWidget: continueWidget,
            ),
      
            Expanded(
              child: wrapperWidget,
            ),
          ],
        ),
      ),
    );
  }
}