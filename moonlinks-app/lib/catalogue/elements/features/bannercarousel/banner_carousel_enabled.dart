import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moonlinks/catalogue/elements/features/bannercarousel/banner_carousel_item.dart';
import 'package:moonlinks/catalogue/utils/catalogue_provider.dart';

class BannerCarouselEnabled extends ConsumerStatefulWidget {
  const BannerCarouselEnabled({super.key});

  @override
  ConsumerState<BannerCarouselEnabled> createState() =>
      _BannerCarouselEnabledState();
}

class _BannerCarouselEnabledState extends ConsumerState<BannerCarouselEnabled> {
  @override
  Widget build(BuildContext context) {
    final catalogueState = ref.watch(catalogueProvider);
    final catalogueNotifier = ref.read(catalogueProvider.notifier);

    final bannerImages = List<String?>.from(
      catalogueState['payload']['banner-carousel'] ?? [null, null, null],
    );

    final int visibleSlots =
        (bannerImages.where((b) => b != null && b.isNotEmpty).length + 1)
            .clamp(1, 3);

    void uploadImage(int index, String url) {
      bannerImages[index] = url;
      catalogueNotifier.addOrUpdateInfo('banner-carousel', bannerImages);
    }

    void deleteImage(int index) {
      bool needsReorder = false;
      for (int i = index + 1; i < 3; i++) {
        if (bannerImages[i] != null && bannerImages[i]!.isNotEmpty) {
          needsReorder = true;
          break;
        }
      }

      if (needsReorder) {
        for (int i = index; i < 3; i++) {
          if (i == 2) {
            bannerImages[i] = null;
          } else {
            bannerImages[i] = bannerImages[i + 1];
          }
        }
      } else {
        bannerImages[index] = null;
      }

      catalogueNotifier.addOrUpdateInfo('banner-carousel', bannerImages);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        for (int i = 0; i < visibleSlots; i++)
          BannerCarouselItem(
            imageUrl: bannerImages[i],
            onUpload: (url) => uploadImage(i, url),
            onDelete: () => deleteImage(i),
          ),
      ],
    );
  }
}
