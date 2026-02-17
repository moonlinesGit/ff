import 'dart:typed_data';
import 'package:crop_your_image/crop_your_image.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:moonlinks/functions/secure_storage.dart';
import 'package:moonlinks/menu/api/menu.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_button.dart';

final menuAPI = MenuService();
final ImagePicker _picker = ImagePicker();

Future<String> customPickImage(BuildContext context, double aspectRatio) async {
  final picked = await _picker.pickImage(source: ImageSource.gallery);
  if (picked == null) return '';

  final bytes = await picked.readAsBytes();

  final cropController = CropController();
  Uint8List? croppedData;

  croppedData = await showDialog<Uint8List>(
    context: context,
    barrierDismissible: false,
    builder: (_) => Dialog(
      child: SizedBox(
        width: 400,
        height: 450,
        child: Column(
          children: [
            Expanded(
              child: Crop(
                image: bytes,
                controller: cropController,
                aspectRatio: aspectRatio,
                onCropped: (result) {
                  switch (result) {
                    case CropSuccess(:final croppedImage):
                      Navigator.of(context).pop(croppedImage);
                    case CropFailure():
                      Navigator.of(context).pop();
                  }
                },
                withCircleUi: false,
                baseColor: Colors.black,
                maskColor: Colors.black.withAlpha(100),
                cornerDotBuilder: (size, edgeAlignment) =>
                    DotControl(color: Colors.white),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CustomMenuButton(
                onPressed: () {
                  cropController.crop();
                },
                child: 'Add Image',
              ),
            ),
          ],
        ),
      ),
    ),
  );

  if (croppedData == null) return '';

  // 🔵 SHOW LOADER BEFORE UPLOAD
  showLoader(context);

  try {
    String? token = await readToken();
    if (token == null) {
      hideLoader(context);
      return '';
    }

    final url = await menuAPI.uploadImage(croppedData, picked.name, token);

    hideLoader(context);
    return url;
  } catch (e) {
    hideLoader(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Upload failed')),
    );
    return '';
  }
}

void showLoader(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => const Center(
      child: CircularProgressIndicator(
        color: Colors.purple,
      ),
    ),
  );
}

void hideLoader(BuildContext context) {
  Navigator.of(context, rootNavigator: true).pop();
}

//String customServerName = 'http://localhost:3000';
String customServerName = 'https://api.moonlinks.me';
