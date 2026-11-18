class ExtraInfo {
  final String info;
  final List<String> tags;
  final List<String> images;
  final List<String> randomImages;
  final bool hasCGsGallery;

  ExtraInfo({
    required this.info,
    required this.tags,
    required this.images,
    required this.randomImages,
    required this.hasCGsGallery,
  });

  factory ExtraInfo.empty() => ExtraInfo(
    info: '',
    tags: const [],
    images: const [],
    randomImages: const [],
    hasCGsGallery: false,
  );
}