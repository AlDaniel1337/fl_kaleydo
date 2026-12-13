import 'dart:io';
import 'package:kaleydo/app/modules/gallery/presentation/views/gallery_modal_view.dart';
import 'package:kaleydo/app/shared/widgets/hover_zoom.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:kaleydo/app/config/theme/app_colors.dart';
import 'package:kaleydo/app/data/models/franchise_model.dart';
import 'package:kaleydo/app/modules/reader/presentation/views/reader_view.dart';

class BookGridItem extends StatelessWidget {
  const BookGridItem({
    super.key,
    required this.items,
    required this.chapter,
    required this.idx,
    this.firstImage,
  });

  final List<FranchiseItemModel> items;
  final String? firstImage;
  final FranchiseItemModel chapter;
  final int idx;

  @override
  Widget build(BuildContext context) {
    return InkWell(
    
      onTap: () {
        Get.toNamed(
          ReaderView.route,
          arguments: {
            'chapterList': items,
            'currentIndex': idx,
          },
        );
      },
    
      borderRadius: BorderRadius.circular(8),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.cardBorder),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          alignment: AlignmentDirectional.bottomStart,
          children: [
            
            //: Imagen de la primera página como miniatura
            Positioned.fill(
              child: ClipRRect( // Opcional: Evita que la imagen se salga del espacio reservado al ampliarse
                child: HoverZoom(
                  scale: 1.1, // Ajusta qué tanto quieres que se amplíe (ej. 1.1 = 10%)
                  child: firstImage != null
                    ? Image.file(
                        File(firstImage!),
                        fit: BoxFit.cover,
                        cacheWidth: 300,
                      )
                    : Container(
                        color: Colors.black26,
                        child: const Icon(Icons.broken_image_rounded, color: Colors.white54),
                      ),
                ),
              ),
            ),
    
            //: Título del capítulo
            Positioned(
              left: -1,
              right: -1,
              bottom: -1,
              child: Container(
                padding: const EdgeInsets.all(8),
                color: AppColors.cardBackground,
                child: Text(
                  chapter.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            //: Abrir en modo galería
            Positioned(
              top: 8,
              right: 8,
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: Colors.black45,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  tooltip: 'Abrir en modo galería',
                  icon: const Icon(Icons.photo_library, size: 16),
                  color: Colors.white70,
                  onPressed: () {
                    openGalleryModal(
                      context: context,
                      imageUrls: chapter.pagePaths,
                      useMangaMode: true,
                    );
                  },
                ),
              ),
            ),
    
          ],
        ),
      ),
    );
  }
}