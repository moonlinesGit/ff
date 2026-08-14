import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moonlinks/catalogue/elements/item/images/catalogue_item_images.dart';
import 'package:moonlinks/catalogue/elements/item/parameter_values/catalogue_parameter_editor.dart';
import 'package:moonlinks/catalogue/utils/catalogue_provider.dart';
import 'package:moonlinks/elements/appbar.dart';
import 'package:moonlinks/functions/context_extension.dart';
import 'package:moonlinks/l10n/app_localizations.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_button.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_checkbox.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_input.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_title.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_title_section.dart';
import 'package:uuid/uuid.dart';

class CatalogueItemEditor extends ConsumerStatefulWidget {
  final String categoryUuid;
  final String subcategoryUuid;
  final dynamic item;
  const CatalogueItemEditor(
      {super.key,
      required this.item,
      required this.categoryUuid,
      required this.subcategoryUuid});

  @override
  ConsumerState<CatalogueItemEditor> createState() =>
      _CatalogueItemEditorState();
}

class _CatalogueItemEditorState extends ConsumerState<CatalogueItemEditor> {
  late TextEditingController titleController;
  late TextEditingController descriptionController;
  late TextEditingController skuController;
  late TextEditingController defaultPriceController;
  late TextEditingController offerController;
  late TextEditingController tagSearchController;
  // extras controllers
  late TextEditingController widthController;
  late TextEditingController heightController;
  late TextEditingController depthController;
  String sizeUnit = 'cm';
  String weightUnit = 'kg';
  late TextEditingController weightController;
  final sizeUnits = ['cm', 'm', 'mm', 'inch', 'ft'];
  final weightUnits = ['kg', 'g', 'lb', 'oz', 'liter'];

  Map<String, TextEditingController> _priceControllers = {};
  // Map<String, TextEditingController> _qtyControllers = {};

  late int currentIndexOrder;
  bool isParameterEditorOpen = false;
  bool isExtrasOpen = false;
  bool isFeatured = false;
  bool isBadgeNew = false;
  bool isBadgeOffer = false;
  bool isTagEditorOpen = false;

  String? chosenParameter;
  dynamic itemInfo;
  bool isModified = false;
  Future<void> _saveItem() async {
    itemInfo['title'] = titleController.text.trim();
    itemInfo['description'] = descriptionController.text.trim();
    itemInfo['sku'] = skuController.text.trim();
    itemInfo['tags'] ??= [];
    itemInfo['is_featured'] = isFeatured;
    itemInfo['main_price'] =
        double.tryParse(defaultPriceController.text) ?? 0.0;
    itemInfo['display_order'] = currentIndexOrder;
    itemInfo['images'] ??= [];
    itemInfo['badges'] = {
      'new': isBadgeNew,
      'offer': {
        'enabled': isBadgeOffer,
        'percentage':
            isBadgeOffer ? double.tryParse(offerController.text) ?? 0 : 0,
      },
    };
    itemInfo['main_image_url'] ??= '';
    itemInfo['is_active'] ??= 1;
    itemInfo['pricing_config'] ??= {
      'template_name': null,
      'derived_from': null,
      'is_modified': false,
      'parameters': [],
      'combinations': [],
    };
    itemInfo['pricing_config']['parameters'] ??= [];
    itemInfo['pricing_config']['combinations'] ??= [];
    itemInfo['extras'] = {
      'size': {
        'width': double.tryParse(widthController.text),
        'height': double.tryParse(heightController.text),
        'depth': double.tryParse(depthController.text),
        'unit': sizeUnit,
      },
      'weight': {
        'value': double.tryParse(weightController.text),
        'unit': weightUnit,
      },
    };
    await ref.read(catalogueProvider.notifier).addOrModifyItem(
          widget.categoryUuid,
          widget.subcategoryUuid,
          itemInfo,
        );
  }

  @override
  void initState() {
    super.initState();
    if (widget.item != null) {
      itemInfo = Map<String, dynamic>.from(widget.item);
      isFeatured = itemInfo['is_featured'] ?? false;
      final badges = itemInfo['badges'];
      if (badges is Map) {
        isBadgeNew = badges['new'] ?? false;
        isBadgeOffer = badges['offer']?['enabled'] ?? false;
      } else {
        isBadgeNew = false;
        isBadgeOffer = false;
      }
      itemInfo['pricing_config'] =
          Map<String, dynamic>.from(widget.item['pricing_config'] ?? {});
      itemInfo['pricing_config']['parameters'] = List<dynamic>.from(
          widget.item['pricing_config']?['parameters'] ?? []);
      itemInfo['pricing_config']['combinations'] = List<dynamic>.from(
          widget.item['pricing_config']?['combinations'] ?? []);
      itemInfo['images'] = List<dynamic>.from(widget.item['images'] ?? []);
      itemInfo['tags'] = List<dynamic>.from(widget.item['tags'] ?? []);

      final extras = itemInfo['extras'];
      if (extras is Map) {
        sizeUnit = extras['size']?['unit'] ?? 'cm';
        weightUnit = extras['weight']?['unit'] ?? 'kg';
      }
    } else {
      // fresh item
      itemInfo = {
        'uuid': 'item-${const Uuid().v4()}',
        'title': '',
        'description': '',
        'is_featured': false,
        'sku': '',
        'tags': [],
        'main_image_url': '',
        'badges': {
          'new': false,
          'offer': {'enabled': false, 'percentage': 0},
        },
        'is_active': 1,
        'display_order': 0,
        'images': [],
        'main_price': '',
        'pricing_config': {
          'template_name': null,
          'derived_from': null,
          'is_modified': false,
          'parameters': [],
          'combinations': [],
        },
        'extras': {
          'size': {'width': null, 'height': null, 'depth': null, 'unit': 'cm'},
          'weight': {'value': null, 'unit': 'kg'},
        },
      };
    }
    titleController = TextEditingController(
        text: widget.item != null ? widget.item!['title'] ?? '' : '');
    titleController.addListener(() => setState(() => isModified = true));

    descriptionController = TextEditingController(
        text: widget.item != null ? widget.item!['description'] ?? '' : '');
    descriptionController.addListener(() => setState(() => isModified = true));
    skuController = TextEditingController(
        text: widget.item != null ? widget.item!['sku'] ?? '' : '');
    skuController.addListener(() => setState(() => isModified = true));

    defaultPriceController = TextEditingController(
        text: widget.item != null
            ? widget.item!['main_price'].toString() ?? ''
            : '');
    defaultPriceController.addListener(() => setState(() => isModified = true));
    offerController = TextEditingController(
        text: widget.item != null && widget.item!['badges'] is Map
            ? (widget.item!['badges']['offer']?['percentage'] ?? 0).toString()
            : '');
    offerController.addListener(() => setState(() => isModified = true));
    tagSearchController = TextEditingController();
    tagSearchController.addListener(() => setState(() {}));
    if (widget.item == null) {
      final items = ref
          .read(catalogueProvider.notifier)
          .searchSubCategoryNode(widget.categoryUuid, widget.subcategoryUuid);
      currentIndexOrder = items['items']?.length ?? 0;
    } else {
      currentIndexOrder = widget.item!['display_order'];
    }

    final extrasMap = (widget.item != null && widget.item!['extras'] is Map)
        ? widget.item!['extras'] as Map
        : null;
    final sizeMap = (extrasMap != null && extrasMap['size'] is Map)
        ? extrasMap['size'] as Map
        : null;
    final weightMap = (extrasMap != null && extrasMap['weight'] is Map)
        ? extrasMap['weight'] as Map
        : null;

    widthController =
        TextEditingController(text: sizeMap?['width']?.toString() ?? '');
    widthController.addListener(() => setState(() => isModified = true));

    heightController =
        TextEditingController(text: sizeMap?['height']?.toString() ?? '');
    heightController.addListener(() => setState(() => isModified = true));

    depthController =
        TextEditingController(text: sizeMap?['depth']?.toString() ?? '');
    depthController.addListener(() => setState(() => isModified = true));

    weightController =
        TextEditingController(text: weightMap?['value']?.toString() ?? '');
    weightController.addListener(() => setState(() => isModified = true));
    _syncControllers();
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    skuController.dispose();
    defaultPriceController.dispose();
    offerController.dispose();
    tagSearchController.dispose();
    widthController.dispose();
    heightController.dispose();
    depthController.dispose();
    weightController.dispose();
    for (final c in _priceControllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _addOrUpdateParameter(Map<String, dynamic> parameter) {
    final index = (itemInfo['pricing_config']['parameters'] as List)
        .indexWhere((p) => p['id'] == parameter['id']);

    setState(() {
      if (index == -1) {
        itemInfo['pricing_config']['parameters'].add(parameter);
      } else {
        itemInfo['pricing_config']['parameters'][index] = parameter;
      }
      isModified = true;
    });

    _rebuildCombinations();
    setState(() => isParameterEditorOpen = false);
  }

  void _rebuildCombinations() {
    final pricingParams = (itemInfo['pricing_config']['parameters'] as List)
        .where((p) => p['affects_pricing'] == true)
        .toList();

    if (pricingParams.isEmpty ||
        pricingParams.any((p) => (p['values'] as List? ?? []).isEmpty)) {
      setState(() => itemInfo['pricing_config']['combinations'] = []);
      return;
    }

    final valueIdLists = pricingParams
        .map((p) => (p['values'] as List)
            .map<String>((v) => '${p['id']}|${v['id']}')
            .toList())
        .toList();

    final product = _cartesianProduct(valueIdLists);
    final existing =
        List.from(itemInfo['pricing_config']['combinations'] ?? []);

    final newCombinations = product.map((ids) {
      Map<String, dynamic>? match;
      try {
        match = existing.firstWhere(
          (c) => _listsEqual(List<String>.from(c['ids']), ids),
        );
      } catch (_) {
        match = null;
      }

      final labels = ids.map((compositeId) {
        final parts = compositeId.split('|');
        final paramId = parts[0];
        final valId = parts[1];

        for (final p in pricingParams) {
          if (p['id'] != paramId) continue;
          dynamic val;
          try {
            val = (p['values'] as List).firstWhere((v) => v['id'] == valId);
          } catch (_) {
            val = null;
          }
          if (val != null) return val['label'] as String;
        }
        return compositeId;
      }).toList();

      return {
        'ids': ids,
        'labels': labels,
        'price': match?['price'],
        'quantity': match?['quantity'],
      };
    }).toList();

    setState(
        () => itemInfo['pricing_config']['combinations'] = newCombinations);
    _syncControllers();
  }

  List<List<String>> _cartesianProduct(List<List<String>> lists) {
    var result = <List<String>>[[]];
    for (final list in lists) {
      result =
          result.expand((combo) => list.map((val) => [...combo, val])).toList();
    }
    return result;
  }

  bool _listsEqual(List<String> a, List<String> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  void _reorderParameter(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex--;
    final item = itemInfo['pricing_config']['parameters'].removeAt(oldIndex);
    itemInfo['pricing_config']['parameters'].insert(newIndex, item);
    for (int i = 0; i < itemInfo['pricing_config']['parameters'].length; i++) {
      itemInfo['pricing_config']['parameters'][i]['display_order'] = i;
    }
  }

  void _deleteParameter(id) {
    setState(() {
      (itemInfo['pricing_config']['parameters'] as List)
          .removeWhere((c) => c['id'] == id);
      for (int i = 0; i < (itemInfo['images'] as List).length; i++) {
        if (itemInfo['images'][i]['pinned_parameter_id'] == id) {
          itemInfo['images'][i]['pinned_parameter_id'] = null;
          itemInfo['images'][i]['pinned_value_id'] = null;
        }
      }
      isModified = true;
    });
    _rebuildCombinations();
  }

  void _showDiscardDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: Colors.purple, width: 2),
        ),
        title: const Text('Unsaved Changes',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: const Text(
            'You have unsaved changes. What would you like to do?',
            style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Discard',
                style: TextStyle(color: Colors.redAccent)),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await _saveItem();
              Navigator.pop(context);
            },
            child: const Text('Save & Exit',
                style: TextStyle(color: Colors.greenAccent)),
          ),
        ],
      ),
    );
  }

  void _syncControllers() {
    final combinations = itemInfo['pricing_config']['combinations'] as List;
    final newKeys =
        combinations.map((c) => (c['ids'] as List).join('|')).toSet();
    _priceControllers.removeWhere((key, controller) {
      if (!newKeys.contains(key)) {
        controller.dispose();
        return true;
      }
      return false;
    });

    for (final combo in combinations) {
      final key = (combo['ids'] as List).join('|');
      if (!_priceControllers.containsKey(key)) {
        _priceControllers[key] = TextEditingController(
          text: combo['price']?.toString() ?? '',
        );
      }
    }
  }

  Widget _buildCombinationTable() {
    final combinations = itemInfo['pricing_config']['combinations'] as List;
    final pricingParams = (itemInfo['pricing_config']['parameters'] as List)
        .where((p) => p['affects_pricing'] == true)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        const Text('Pricing Combinations',
            style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16)),
        const SizedBox(height: 8),
        Row(
          children: [
            ...pricingParams.map((p) => Expanded(
                  child: Text(p['name'],
                      style: const TextStyle(
                          color: Colors.white54,
                          fontWeight: FontWeight.bold,
                          fontSize: 12)),
                )),
            // price header
            const SizedBox(
              width: 90,
              child: Text('Price',
                  style: TextStyle(
                      color: Colors.white54,
                      fontWeight: FontWeight.bold,
                      fontSize: 12)),
            ),
            // qty header — commented out for now
            // const SizedBox(
            //   width: 80,
            //   child: Text('Qty',
            //       style: TextStyle(color: Colors.white54, fontSize: 12)),
            // ),
          ],
        ),

        const Divider(color: Colors.white24),

        // data rows
        ...() {
          final rows = <Widget>[];
          for (final combo in combinations) {
            final key = (combo['ids'] as List).join('|');
            final controller = _priceControllers[key];
            if (controller == null) continue;
            final labels = combo['labels'] as List;
            rows.add(
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    ...labels.map((label) => Expanded(
                          child: Text(label.toString(),
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 13)),
                        )),
                    SizedBox(
                      width: 90,
                      child: TextField(
                        controller: controller,
                        keyboardType: const TextInputType.numberWithOptions(
                            decimal: true),
                        style:
                            const TextStyle(color: Colors.white, fontSize: 13),
                        decoration: InputDecoration(
                          hintText: defaultPriceController.text.isEmpty
                              ? 'Default'
                              : defaultPriceController.text,
                          hintStyle: const TextStyle(
                              color: Colors.white38, fontSize: 12),
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 6),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6),
                            borderSide: const BorderSide(color: Colors.white24),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6),
                            borderSide: const BorderSide(color: Colors.white24),
                          ),
                        ),
                        onChanged: (val) {
                          final combos = itemInfo['pricing_config']
                              ['combinations'] as List;
                          final index = combos.indexWhere(
                              (c) => (c['ids'] as List).join('|') == key);
                          if (index != -1) {
                            combos[index]['price'] = double.tryParse(val);
                            isModified = true;
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
          return rows;
        }(),
      ],
    );
  }

  //images carousel
  void _addGalleryImage(String url) {
    setState(() {
      (itemInfo['images'] as List).add({
        'url': url,
        'display_order': (itemInfo['images'] as List).length,
        'pinned_parameter_id': null,
        'pinned_value_id': null,
      });
      isModified = true;
    });
  }

  void _deleteGalleryImage(int index) {
    setState(() {
      (itemInfo['images'] as List).removeAt(index);
      // reorder display_order
      for (int i = 0; i < (itemInfo['images'] as List).length; i++) {
        itemInfo['images'][i]['display_order'] = i;
      }
      isModified = true;
    });
  }

  void _reorderGalleryImages(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex--;
    setState(() {
      final item = (itemInfo['images'] as List).removeAt(oldIndex);
      (itemInfo['images'] as List).insert(newIndex, item);
      for (int i = 0; i < (itemInfo['images'] as List).length; i++) {
        itemInfo['images'][i]['display_order'] = i;
      }
      isModified = true;
    });
  }

  void _pinGalleryImage(int index, String? paramId, String? valId) {
    setState(() {
      itemInfo['images'][index]['pinned_parameter_id'] = paramId;
      itemInfo['images'][index]['pinned_value_id'] = valId;
      isModified = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isNew = widget.item == null;
    final sortedParameters = [...itemInfo['pricing_config']['parameters']]
      ..sort((a, b) =>
          (a['display_order'] as int).compareTo(b['display_order'] as int));
    final savedTags =
        ref.watch(catalogueProvider)['payload']['saved_tags'] as List? ?? [];
    final availableTags = savedTags
        .where((t) => !(itemInfo['tags'] as List).contains(t))
        .toList();
    return PopScope(
        canPop: !isModified,
        onPopInvokedWithResult: (didPop, _) {
          if (didPop) return;
          _showDiscardDialog();
        },
        child: Scaffold(
            appBar: CustomAppBar(haveIcon: true),
            body: Stack(children: [
              Column(children: [
                Expanded(
                    child: SingleChildScrollView(
                        padding: EdgeInsets.all(20),
                        child: Column(children: [
                          const SizedBox(height: 15),
                          CustomMenuTitle(
                              child: isNew
                                  ? AppLocalizations.of(context)!
                                      .menu_add_item_s
                                  : '${AppLocalizations.of(context)!.menu_edit_item}: ${widget.item!['title']}'),
                          const SizedBox(height: 10),
                          widget.item != null
                              ? Text(
                                  '${AppLocalizations.of(context)!.menu_item_order}: ${widget.item?['display_order'] + 1}',
                                  style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white))
                              : const SizedBox.shrink(),
                          const SizedBox(height: 10),
                          const CustomMenuTitle(child: 'Basic Info'),
                          const SizedBox(height: 8),
                          CustomMenuInput(
                            controller: titleController,
                            hintText: AppLocalizations.of(context)!.item_name,
                            function: (_) {},
                          ),
                          const SizedBox(height: 10),
                          CustomMenuInput(
                              controller: descriptionController,
                              hintText: AppLocalizations.of(context)!
                                  .item_description,
                              function: (_) {}),
                          const SizedBox(height: 10),
                          CustomMenuInput(
                              controller: skuController,
                              hintText: AppLocalizations.of(context)!.item_sku,
                              function: (_) {}),
                          const SizedBox(height: 10),
                          CustomMenuInput(
                              controller: defaultPriceController,
                              hintText: AppLocalizations.of(context)!
                                  .item_default_price,
                              function: (_) {}),
                          const SizedBox(height: 10),
                          CustomMenuTitle(child: 'Feature item'),
                          CustomMenuCheckbox(
                              value: isFeatured,
                              onChanged: (val) {
                                setState(() {
                                  isFeatured = val;
                                  isModified = true;
                                });
                              }),
                          const SizedBox(height: 10),
                          const CustomMenuTitle(child: 'Images'),
                          const SizedBox(height: 8),
                          CatalogueItemImages(
                            mainImageUrl: itemInfo['main_image_url'] ?? '',
                            images: List<Map<String, dynamic>>.from(
                                itemInfo['images'] ?? []),
                            parameters: List<Map<String, dynamic>>.from(
                                itemInfo['pricing_config']['parameters'] ?? []),
                            onMainImageChanged: (url) => setState(() {
                              itemInfo['main_image_url'] = url;
                              isModified = true;
                            }),
                            onAddImage: _addGalleryImage,
                            onDeleteImage: _deleteGalleryImage,
                            onReorderImages: _reorderGalleryImages,
                            onPinImage: _pinGalleryImage,
                          ),
                          const SizedBox(height: 10),
                          CustomTitleSection(
                              title: 'Badges',
                              toolTip: 'Add Badges To Your Catalogue Item',
                              margin: 100),
                          Row(
                            children: [
                              CustomMenuTitle(child: 'Is This Item New?'),
                              CustomMenuCheckbox(
                                  value: isBadgeNew,
                                  onChanged: (val) {
                                    setState(() {
                                      isBadgeNew = val;
                                      isModified = true;
                                    });
                                  })
                            ],
                          ),
                          Column(children: [
                            Row(
                              children: [
                                CustomMenuTitle(child: 'Has an Offer?'),
                                CustomMenuCheckbox(
                                    value: isBadgeOffer,
                                    onChanged: (val) {
                                      setState(() {
                                        isBadgeOffer = val;
                                        isModified = true;
                                      });
                                    })
                              ],
                            ),
                            if (isBadgeOffer)
                              CustomMenuInput(
                                  controller: offerController,
                                  function: (_) {},
                                  hintText: 'enter offer %')
                          ]),
                          const SizedBox(height: 10),
                          const Divider(color: Colors.white24),
                          const SizedBox(height: 8),
                          CustomMenuTitle(child: 'Item Tags'),
                          if (!isTagEditorOpen)
                            IconButton(
                                onPressed: () {
                                  setState(() {
                                    isTagEditorOpen = true;
                                  });
                                },
                                icon: Icon(Icons.add_box_outlined)),
                          if (isTagEditorOpen)
                            Builder(builder: (_) {
                              final query =
                                  tagSearchController.text.trim().toLowerCase();
                              final filteredTags = availableTags
                                  .where((t) =>
                                      query.isEmpty ||
                                      t
                                          .toString()
                                          .toLowerCase()
                                          .contains(query))
                                  .toList();

                              return Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.black,
                                  border: Border.all(color: Colors.white24),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: CustomMenuInput(
                                            controller: tagSearchController,
                                            hintText: 'Search tags',
                                            function: (_) {},
                                          ),
                                        ),
                                        const Icon(Icons.search,
                                            color: Colors.white54),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Container(
                                      height: 200,
                                      child: SingleChildScrollView(
                                        child: ListView(
                                          shrinkWrap: true,
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          children: filteredTags
                                              .map((tag) => ListTile(
                                                    title: Text(tag,
                                                        style: const TextStyle(
                                                            color:
                                                                Colors.white)),
                                                    onTap: () {
                                                      setState(() {
                                                        isModified = true;
                                                        isTagEditorOpen = false;
                                                        (itemInfo['tags']
                                                                as List)
                                                            .add(tag);
                                                      });
                                                    },
                                                  ))
                                              .toList(),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                          const SizedBox(height: 5),
                          Wrap(
                            spacing: 8,
                            runSpacing: 4,
                            children: itemInfo['tags']
                                .map<Widget>((tag) => Chip(
                                      label: Text(tag,
                                          style: const TextStyle(
                                              color: Colors.white)),
                                      backgroundColor: Colors.white12,
                                      deleteIcon: const Icon(Icons.close,
                                          size: 16, color: Colors.redAccent),
                                      onDeleted: () {
                                        setState(() {
                                          (itemInfo['tags'] as List)
                                              .removeWhere((a) => a == tag);
                                        });
                                      },
                                    ))
                                .toList(),
                          ),
                          const SizedBox(height: 10),
                          const Divider(color: Colors.white24),
                          const SizedBox(height: 8),
                          const CustomMenuTitle(child: 'Pricing & Variants'),
                          const SizedBox(height: 8),
                          CustomMenuButton(
                              child: AppLocalizations.of(context)!
                                  .item_add_parameter,
                              onPressed: () => setState(() {
                                    chosenParameter = null;
                                    isParameterEditorOpen = true;
                                  })),
                          const SizedBox(height: 10),
                          if (sortedParameters.isNotEmpty)
                            SizedBox(
                              height: (sortedParameters.length * 56.0)
                                  .clamp(0, 280),
                              child: ReorderableListView(
                                  onReorder: _reorderParameter,
                                  children: [
                                    for (final param in sortedParameters)
                                      ListTile(
                                        key: ValueKey(param['id']),
                                        title: Row(
                                          children: [
                                            Text(
                                              param['name'],
                                              style: const TextStyle(
                                                  color: Colors.white),
                                            ),
                                            const SizedBox(width: 8),
                                            Text(
                                              param['type'],
                                              style: const TextStyle(
                                                  color: Colors.white54,
                                                  fontSize: 12),
                                            ),
                                          ],
                                        ),
                                        trailing: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            IconButton(
                                              icon: const Icon(Icons.edit,
                                                  color: Colors.white54,
                                                  size: 18),
                                              onPressed: () => setState(() {
                                                chosenParameter = param['id'];
                                                isParameterEditorOpen = true;
                                              }),
                                            ),
                                            IconButton(
                                              icon: const Icon(Icons.delete,
                                                  color: Colors.redAccent,
                                                  size: 18),
                                              onPressed: () =>
                                                  _deleteParameter(param['id']),
                                            ),
                                          ],
                                        ),
                                      )
                                  ]),
                            ),
                          if ((itemInfo['pricing_config']['combinations']
                                  as List)
                              .isNotEmpty)
                            _buildCombinationTable(),
                          const Divider(color: Colors.white24),
                          const SizedBox(height: 8),
                          GestureDetector(
                              onTap: () {
                                setState(() {
                                  isExtrasOpen = !isExtrasOpen;
                                });
                              },
                              child: Row(children: [
                                CustomMenuTitle(child: 'Extra Parameters'),
                                Icon(isExtrasOpen
                                    ? Icons.arrow_upward
                                    : Icons.arrow_downward)
                              ])),
                          if (isExtrasOpen)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Size section
                                const Text('Size',
                                    style: TextStyle(
                                        color: Colors.white54, fontSize: 13)),
                                const SizedBox(height: 8),
                                Row(
                                  spacing: 8,
                                  children: [
                                    Expanded(
                                        child: CustomMenuInput(
                                      controller: widthController,
                                      hintText: 'Width',
                                      function: (_) {
                                        isModified = true;
                                      },
                                    )),
                                    Expanded(
                                        child: CustomMenuInput(
                                      controller: heightController,
                                      hintText: 'Height',
                                      function: (_) {
                                        isModified = true;
                                      },
                                    )),
                                    Expanded(
                                        child: CustomMenuInput(
                                      controller: depthController,
                                      hintText: 'Depth',
                                      function: (_) {
                                        isModified = true;
                                      },
                                    )),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                DropdownButton<String>(
                                  value: sizeUnit,
                                  dropdownColor: Colors.black,
                                  style: const TextStyle(color: Colors.white),
                                  items: sizeUnits
                                      .map((u) => DropdownMenuItem(
                                          value: u, child: Text(u)))
                                      .toList(),
                                  onChanged: (val) => setState(() {
                                    sizeUnit = val!;
                                    isModified = true;
                                  }),
                                ),
                                const SizedBox(height: 16),

                                // Weight section
                                const Text('Weight',
                                    style: TextStyle(
                                        color: Colors.white54, fontSize: 13)),
                                const SizedBox(height: 8),
                                Row(
                                  spacing: 8,
                                  children: [
                                    Expanded(
                                        child: CustomMenuInput(
                                      controller: weightController,
                                      hintText: 'Value',
                                      function: (_) {
                                        isModified = true;
                                      },
                                    )),
                                    DropdownButton<String>(
                                      value: weightUnit,
                                      dropdownColor: Colors.black,
                                      style:
                                          const TextStyle(color: Colors.white),
                                      items: weightUnits
                                          .map((u) => DropdownMenuItem(
                                              value: u, child: Text(u)))
                                          .toList(),
                                      onChanged: (val) => setState(() {
                                        weightUnit = val!;
                                        isModified = true;
                                      }),
                                    ),
                                  ],
                                ),
                              ],
                            )
                        ]))),
                SafeArea(
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(color: Colors.white),
                    padding: const EdgeInsets.all(16),
                    child: Center(
                      child: Column(
                        children: [
                          CustomMenuButton(
                              child: AppLocalizations.of(context)!.item_save,
                              onPressed: () async {
                                await _saveItem();
                                Navigator.pop(context);
                              },
                              fontSize: 32,
                              fontWeight: FontWeight.w800)
                        ],
                      ),
                    ),
                  ),
                )
              ]),
              isParameterEditorOpen
                  ? Stack(children: [
                      Positioned.fill(
                          child: GestureDetector(
                        onTap: () => setState(() {
                          isParameterEditorOpen = false;
                        }),
                        child: Container(
                          color: const Color.fromARGB(167, 197, 197, 197),
                        ),
                      )),
                      Center(
                          child: Container(
                              width: context.screenWidth *
                                  (context.isWide ? .4 : .9),
                              height: 700,
                              decoration: BoxDecoration(
                                  color: Colors.black,
                                  border:
                                      Border.all(color: Colors.white, width: 3),
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: const [
                                    BoxShadow(
                                        color: Colors.black,
                                        blurRadius: 20,
                                        spreadRadius: 2)
                                  ]),
                              padding: const EdgeInsets.all(16),
                              child: SingleChildScrollView(
                                  child:
                                      //parameters
                                      Column(children: [
                                CatalogueParameterEditor(
                                  parameters: itemInfo['pricing_config']
                                      ['parameters'],
                                  chosenParameter: chosenParameter,
                                  addOrUpdateParameter: _addOrUpdateParameter,
                                )
                              ]))))
                    ])
                  : const SizedBox.shrink(),
            ])));
  }
}
