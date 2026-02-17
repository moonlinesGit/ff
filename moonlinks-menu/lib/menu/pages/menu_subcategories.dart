import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moonlinks/elements/appbar.dart';
import 'package:moonlinks/menu/elements/sub/custom_subcategory.dart';
import 'package:moonlinks/menu/elements/sub/custom_subcategory_editor.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_button.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_title.dart';
import 'package:moonlinks/menu/pages/menu_items.dart';
import 'package:moonlinks/menu/utils/menu_provider.dart';

class MenuSubcategories extends ConsumerStatefulWidget {
  final String catUuid;
  const MenuSubcategories({super.key, required this.catUuid});
  @override
  ConsumerState<MenuSubcategories> createState() => _MenuSubcategories();
}

class _MenuSubcategories extends ConsumerState<MenuSubcategories> {
/*   @override
  initState() {
    super.initState();
    final loadedSub =
        ref.read(menuProvider.notifier).searchCategoryNode(widget.catUuid);
    setState(() {
      subcategories = loadedSub;
    });
  } */

  bool isEditorOpen = false;
  LinkedHashMap<dynamic, dynamic>? subcategorySelected;
  void addNewClicked() {
    setState(() {
      subcategorySelected = null;
      isEditorOpen = true;
    });
  }

  void closeEditor() {
    setState(() {
      subcategorySelected = null;
      isEditorOpen = false;
    });
  }

  void updateSub(LinkedHashMap<dynamic, dynamic>? sub) {
    setState(() {
      subcategorySelected = sub;
      isEditorOpen = true;
    });
  }

  void deleteSub(String subUuid) {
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
              child: CustomMenuTitle(child: 'Delete Subcategory?')),
          content: Text(
              'Are you sure you want to delete the subcategory? all its items will be deleted'),
          actions: [
            CustomMenuButton(
                onPressed: () => Navigator.pop(context), child: 'Cancel'),
            CustomMenuButton(
                onPressed: () {
                  ref
                      .read(menuProvider.notifier)
                      .deleteSubcategory(subUuid, widget.catUuid);
                  Navigator.of(context).pop();
                },
                child: 'Delete'),
          ],
        );
      },
    );
  }

  void navigateItems(String subUuid) {
    Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              MenuItems(catUuid: widget.catUuid, subcatUuid: subUuid),
        ));
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(menuProvider);
    final subcategories =
        ref.read(menuProvider.notifier).searchCategoryNode(widget.catUuid);
    final title = subcategories["title"];
    return Scaffold(
        appBar: CustomAppBar(haveIcon: true),
        body: Stack(
          children: [
            Column(children: [
              Expanded(
                  child: SingleChildScrollView(
                      padding: EdgeInsets.all(20),
                      child: Column(children: [
                        const SizedBox(height: 30),
                        Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CustomMenuTitle(child: 'Subcategories for $title')
                            ]),
                        const SizedBox(height: 20),
                        (subcategories['subcategories'].isNotEmpty)
                            ? Column(
                                children: subcategories['subcategories']
                                    .map<Widget>((sub) {
                                  return CustomSubcategory(
                                      key: ValueKey(sub['uuid']),
                                      title: sub['title'],
                                      update: () => updateSub(sub),
                                      itemNumber: sub['items'].length,
                                      delete: () => deleteSub(sub['uuid']),
                                      navigateItems: () =>
                                          navigateItems(sub['uuid']));
                                }).toList(),
                              )
                            : const Text('No Subcategories Found'),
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
                            child: 'ADD SUBCATEGORY',
                            onPressed: addNewClicked,
                            fontSize: 32,
                            fontWeight: FontWeight.w800)
                      ],
                    ),
                  ),
                ),
              )
            ]),
            CustomSubcategoryEditor(
                key: ValueKey(subcategorySelected != null
                    ? subcategorySelected!['uuid']
                    : 'new'),
                isEditOpen: isEditorOpen,
                closeEditor: closeEditor,
                subcategory: subcategorySelected,
                categoryUuid: widget.catUuid)
          ],
        ));
  }
}
