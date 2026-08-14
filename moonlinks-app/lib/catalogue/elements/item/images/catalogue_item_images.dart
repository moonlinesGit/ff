import 'package:flutter/material.dart';
import 'package:moonlinks/catalogue/elements/catalogue_image_picker.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_button.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_title.dart';

class CatalogueItemImages extends StatefulWidget {
  final String mainImageUrl;
  final List<Map<String, dynamic>> images;
  final List<Map<String, dynamic>> parameters;
  final Function(String url) onMainImageChanged;
  final Function(String url) onAddImage;
  final Function(int index) onDeleteImage;
  final Function(int oldIndex, int newIndex) onReorderImages;
  final Function(int index, String? paramId, String? valId) onPinImage;
  const CatalogueItemImages(
      {super.key,
      required this.mainImageUrl,
      required this.images,
      required this.parameters,
      required this.onMainImageChanged,
      required this.onAddImage,
      required this.onDeleteImage,
      required this.onReorderImages,
      required this.onPinImage});

  @override
  State<CatalogueItemImages> createState() => _CatalogueItemImagesState();
}

class _CatalogueItemImagesState extends State<CatalogueItemImages> {
  bool isPinPickerOpen = false;
  int? pinningImageIndex;
  String? selectedPinParamId;

  void _pickMainImage() async {
    final url = await catalogueCustomPickImage(context, 1);
    if (url.isNotEmpty) {
      widget.onMainImageChanged(url);
    }
  }

  void _pickAndAddImage() async {
    final url = await catalogueCustomPickImage(context, 1);
    if (url.isNotEmpty) {
      widget.onAddImage(url);
    }
  }

  void _openPinPicker(int index) {
    setState(() {
      isPinPickerOpen = true;
      pinningImageIndex = index;
      selectedPinParamId = null;
    });
  }

  void _closePinPicker() {
    setState(() {
      isPinPickerOpen = false;
      pinningImageIndex = null;
      selectedPinParamId = null;
    });
  }

  void _confirmPin(String valId, String valLabel) {
    if (pinningImageIndex == null || selectedPinParamId == null) return;
    widget.onPinImage(pinningImageIndex!, selectedPinParamId, valId);
    _closePinPicker();
  }

  void _clearPin(int index) {
    widget.onPinImage(index, null, null);
    _closePinPicker();
  }

  String _getPinLabel(Map<String, dynamic> image) {
    final paramId = image['pinned_parameter_id'];
    final valId = image['pinned_value_id'];
    if (paramId == null || valId == null) return 'No pin';

    for (final p in widget.parameters) {
      if (p['id'] != paramId) continue;
      for (final v in (p['values'] as List? ?? [])) {
        if (v['id'] == valId) {
          return '${p['name']}: ${v['label']}';
        }
      }
    }
    return 'No pin';
  }

  @override
  Widget build(BuildContext context) {
    final sortedImages = [...widget.images]..sort((a, b) =>
        (a['display_order'] as int).compareTo(b['display_order'] as int));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Main Image ──────────────────────────────────────
        const CustomMenuTitle(child: 'Main Image'),
        const SizedBox(height: 8),

        widget.mainImageUrl.isNotEmpty
            ? Column(
                spacing: 10,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      '$customServerName${widget.mainImageUrl}',
                      width: 180,
                      height: 180,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 10,
                    children: [
                      CustomMenuButton(
                        child: 'Change',
                        onPressed: _pickMainImage,
                      ),
                      CustomMenuButton(
                        child: 'Delete',
                        onPressed: () => widget.onMainImageChanged(''),
                      ),
                    ],
                  ),
                ],
              )
            : Align(
                alignment: Alignment.center,
                child: SizedBox(
                  width: 100,
                  height: 100,
                  child: ElevatedButton(
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.white),
                    onPressed: _pickMainImage,
                    child: const Icon(
                      Icons.add_a_photo,
                      color: Colors.black,
                      size: 50,
                    ),
                  ),
                ),
              ),

        const SizedBox(height: 16),
        const Divider(color: Colors.white24),
        const SizedBox(height: 8),

        // ── Gallery ─────────────────────────────────────────
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Gallery',
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16),
            ),
            TextButton.icon(
              onPressed: _pickAndAddImage,
              icon: const Icon(Icons.add, color: Colors.white, size: 18),
              label: const Text('Add Image',
                  style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
        const SizedBox(height: 8),

        // gallery list
        if (sortedImages.isNotEmpty)
          SizedBox(
            height: (sortedImages.length * 80.0).clamp(0, 400),
            child: ReorderableListView(
              onReorder: widget.onReorderImages,
              children: [
                for (int i = 0; i < sortedImages.length; i++)
                  ListTile(
                    key: ValueKey(sortedImages[i]['url']),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Image.network(
                        '$customServerName${sortedImages[i]['url']}',
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      _getPinLabel(sortedImages[i]),
                      style: TextStyle(
                        color: sortedImages[i]['pinned_value_id'] != null
                            ? Colors.greenAccent
                            : Colors.white54,
                        fontSize: 12,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(
                            sortedImages[i]['pinned_value_id'] != null
                                ? Icons.link
                                : Icons.link_off,
                            color: sortedImages[i]['pinned_value_id'] != null
                                ? Colors.greenAccent
                                : Colors.white38,
                            size: 18,
                          ),
                          onPressed: () => _openPinPicker(i),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete,
                              color: Colors.redAccent, size: 18),
                          onPressed: () => widget.onDeleteImage(i),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),

        if (sortedImages.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Center(
              child: Text(
                'No gallery images yet',
                style: TextStyle(color: Colors.white38, fontSize: 13),
              ),
            ),
          ),

        // ── Pin Picker ──────────────────────────────────────
        if (isPinPickerOpen) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white30),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (selectedPinParamId != null)
                      IconButton(
                        icon: const Icon(Icons.arrow_back,
                            color: Colors.white, size: 18),
                        onPressed: () =>
                            setState(() => selectedPinParamId = null),
                      )
                    else
                      const SizedBox.shrink(),
                    Text(
                      selectedPinParamId == null
                          ? 'Pick a parameter'
                          : 'Pick a value',
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14),
                    ),
                    TextButton(
                      onPressed: _closePinPicker,
                      child: const Text('Cancel',
                          style: TextStyle(color: Colors.white54)),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // parameter list
                if (selectedPinParamId == null) ...[
                  if (widget.parameters.isEmpty)
                    const Text(
                      'No parameters added yet',
                      style: TextStyle(color: Colors.white38, fontSize: 13),
                    )
                  else
                    ...widget.parameters.map((p) => ListTile(
                          title: Text(p['name'],
                              style: const TextStyle(color: Colors.white)),
                          subtitle: Text(p['type'],
                              style: const TextStyle(
                                  color: Colors.white54, fontSize: 12)),
                          trailing: const Icon(Icons.chevron_right,
                              color: Colors.white38),
                          onTap: () =>
                              setState(() => selectedPinParamId = p['id']),
                        )),
                  if (pinningImageIndex != null &&
                      sortedImages[pinningImageIndex!]['pinned_value_id'] !=
                          null) ...[
                    const Divider(color: Colors.white24),
                    TextButton(
                      onPressed: () => _clearPin(pinningImageIndex!),
                      child: const Text('Remove pin',
                          style: TextStyle(color: Colors.redAccent)),
                    ),
                  ]
                ],

                // value list
                if (selectedPinParamId != null) ...[
                  ...() {
                    final param = widget.parameters.firstWhere(
                      (p) => p['id'] == selectedPinParamId,
                      orElse: () => {},
                    );
                    final values = (param['values'] as List? ?? []);
                    return values.map((v) => ListTile(
                          leading: param['type'] == 'color' && v['hex'] != null
                              ? Container(
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    color: Color(int.parse((v['hex'] as String)
                                        .replaceAll('#', '0xff'))),
                                    borderRadius: BorderRadius.circular(4),
                                    border: Border.all(color: Colors.white38),
                                  ),
                                )
                              : null,
                          title: Text(v['label'],
                              style: const TextStyle(color: Colors.white)),
                          onTap: () => _confirmPin(v['id'], v['label']),
                        ));
                  }(),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}
