import 'dart:collection';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moonlinks/elements/appbar.dart';
import 'package:moonlinks/menu/elements/category/custom_category.dart';
import 'package:moonlinks/menu/elements/category/custom_category_editor.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_color_picker.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_button.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_title.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_tooltip.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_title_section.dart';
import 'package:moonlinks/menu/utils/menu_provider.dart';

class MenuCategories extends ConsumerStatefulWidget {
  const MenuCategories({super.key});
  @override
  ConsumerState<MenuCategories> createState() => _MenuCategories();
}

class _MenuCategories extends ConsumerState<MenuCategories> {
  @override
  void initState() {
    super.initState();
  }

  bool isEditorOpen = false;
  bool isColorPickerOpen = false;
  LinkedHashMap<dynamic, dynamic>? categorySelected;

  void deleteCategorySelected() {
    setState(() => categorySelected = null);
  }

  void openEditor() => setState(() => isEditorOpen = true);
  void closeEditor() => setState(() => isEditorOpen = false);
  void addNewClicked() {
    setState(() {
      categorySelected = null;
      isEditorOpen = true;
    });
  }

  void updateCategoryClicked(LinkedHashMap<dynamic, dynamic>? category) {
    setState(() {
      categorySelected = category;
      isEditorOpen = true;
    });
  }

  void deleteCategoryClicked(String categoryUuid) {
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return AlertDialog(
            backgroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(
                color: Colors.purple,
                width: 2,
              ),
            ),
            title: Align(
                alignment: Alignment.centerLeft,
                child: CustomMenuTitle(child: 'Delete?')),
            content: Text(
                'Are you sure you want to delete the category? all its subcategories and items will be deleted'),
            actions: [
              CustomMenuButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: 'Cancel'),
              CustomMenuButton(
                  onPressed: () {
                    ref
                        .read(menuProvider.notifier)
                        .deleteCategory(categoryUuid);
                    Navigator.of(context).pop();
                  },
                  child: 'Delete'),
            ],
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    final menuState = ref.watch(menuProvider);
    final categories = menuState['payload']['categories'];
    final menuNotifier = ref.read(menuProvider.notifier);
    Map<String, dynamic> cloneMap(Map<String, dynamic> map) {
      return jsonDecode(jsonEncode(map)) as Map<String, dynamic>;
    }

    return Scaffold(
        appBar: CustomAppBar(haveIcon: true),
        body: Stack(children: [
          Column(children: [
            Expanded(
                child: SingleChildScrollView(
                    padding: EdgeInsets.all(20),
                    child: Column(children: [
                      const SizedBox(height: 30),
                      CustomTitleSection(
                        margin: 100,
                        title: 'Categories',
                        toolTip: 'Add View & Edit Categories',
                      ),
                      const SizedBox(height: 30),
                      Wrap(
                          spacing: 10,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            CustomMenuTitle(child: 'Category Icon Colors'),
                            CustomMenuTooltip(
                                message:
                                    'Choose Icons Color \n This Works Only On Icons'),
                            ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.purple),
                                onPressed: () {
                                  setState(() {
                                    isColorPickerOpen = !isColorPickerOpen;
                                  });
                                },
                                label: Text(
                                    isColorPickerOpen
                                        ? 'close picker'
                                        : 'open picker',
                                    style: TextStyle(color: Colors.white)),
                                icon: Icon(
                                  isColorPickerOpen
                                      ? Icons.arrow_drop_up
                                      : Icons.arrow_drop_down,
                                  color: Colors.white,
                                ))
                          ]),
                      const SizedBox(height: 20),
                      isColorPickerOpen
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              spacing: 10,
                              children: [
                                CustomColorPicker(
                                    text: 'Primary',
                                    color: menuState['payload']['design']
                                        ['category-primary'],
                                    newColor: (newColor) {
                                      final design = cloneMap(
                                          menuState['payload']['design']);
                                      design['category-primary'] = newColor;

                                      menuNotifier.addOrUpdateInfo(
                                          'design', design);
                                    }),
                                CustomColorPicker(
                                    text: 'Secondary',
                                    color: menuState['payload']['design']
                                        ['category-secondary'],
                                    newColor: (newColor) {
                                      final design = cloneMap(
                                          menuState['payload']['design']);
                                      design['category-secondary'] = newColor;

                                      menuNotifier.addOrUpdateInfo(
                                          'design', design);
                                    }),
                              ],
                            )
                          : const SizedBox.shrink(),
                      const SizedBox(height: 30),
                      Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomMenuTitle(child: 'Category list'),
                          ]),
                      const SizedBox(height: 20),
                      (categories != null && categories.isNotEmpty)
                          ? Wrap(
                              spacing: 30,
                              runSpacing: 20,
                              children: categories.map<Widget>((category) {
                                return IntrinsicWidth(
                                    child: CustomCategory(
                                  key: ValueKey(category['uuid']),
                                  hasInventoryFeature: menuState['features']
                                      ['category_image_enabled'],
                                  title: category['title'],
                                  icon: category['icon_key'],
                                  imageUrl: category['image_url'],
                                  subcatNumber:
                                      category['subcategories'].length,
                                  updateCategory: () =>
                                      updateCategoryClicked(category),
                                  deleteCategory: () =>
                                      deleteCategoryClicked(category['uuid']),
                                ));
                              }).toList(),
                            )
                          : const Text('No categories Found'),
                    ]))),
            SafeArea(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(color: Colors.white),
                padding: const EdgeInsets.all(16),
                child: Center(
                  child: Column(
                    children: [
                      /* Text(
                        menuState['meta']['isPublished'] == false
                            ? 'Not Published Yet'.toUpperCase()
                            : 'You Applied Changes'.toUpperCase(),
                        style: TextStyle(
                          color: Colors.red,
                        ),
                      ), */
                      CustomMenuButton(
                          child: 'ADD CATEGORY',
                          onPressed: addNewClicked,
                          fontSize: 30,
                          fontWeight: FontWeight.w800)
                    ],
                  ),
                ),
              ),
            )
          ]),
          CustomCategoryEditor(
            key: ValueKey(
                categorySelected != null ? categorySelected!['uuid'] : 'new'),
            isEditOpen: isEditorOpen,
            hasInventoryFeature: menuState['features']
                ['category_image_enabled'],
            closeEditor: () {
              closeEditor();
              deleteCategorySelected();
            },
            category: categorySelected,
          ),
        ]));
  }
}
