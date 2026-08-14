import 'package:flutter/material.dart';
import 'package:moonlinks/catalogue/elements/catalogue_image_picker.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_button.dart';

class BannerCarouselItem extends StatelessWidget {
  final String? imageUrl;
  final Function(String) onUpload;
  final VoidCallback onDelete;
  const BannerCarouselItem({
    super.key,
    required this.imageUrl,
    required this.onUpload,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final hasImage = imageUrl != null && imageUrl!.isNotEmpty;

    return hasImage
        ? Column(
            spacing: 10,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  '$customServerName$imageUrl',
                  width: double.infinity,
                  height: 160,
                  fit: BoxFit.cover,
                ),
              ),
              CustomMenuButton(
                onPressed: onDelete,
                child: 'Delete',
              ),
            ],
          )
        : Align(
            alignment: Alignment.center,
            child: SizedBox(
              width: 100,
              height: 100,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
                onPressed: () async {
                  final url = await catalogueCustomPickImage(context, 1);
                  if (url.isNotEmpty) {
                    onUpload(url);
                  }
                },
                child: const Icon(
                  Icons.add_a_photo,
                  color: Colors.black,
                  size: 50,
                ),
              ),
            ),
          );
  }
}
