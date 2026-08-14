import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moonlinks/catalogue/utils/catalogue_provider.dart';
import 'package:moonlinks/functions/context_extension.dart';
import 'package:moonlinks/l10n/app_localizations.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_appbar.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_button.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_input.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_title.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_title_section.dart';

class CatalogueItemTags extends ConsumerStatefulWidget {
  const CatalogueItemTags({super.key});

  @override
  ConsumerState<CatalogueItemTags> createState() => _CatalogueItemTagsState();
}

class _CatalogueItemTagsState extends ConsumerState<CatalogueItemTags> {
  bool isEditorOpen = false;
  late TextEditingController tagController;

  @override
  void initState() {
    super.initState();
    tagController = TextEditingController();
  }

  @override
  void dispose() {
    tagController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final catalogueState = ref.watch(catalogueProvider);
    final catalogueTags =
        List<dynamic>.from(catalogueState['payload']['saved_tags'] ?? []);
    final catalogueNotifier = ref.read(catalogueProvider.notifier);
    void deleteTag(tag) {
      catalogueNotifier.deleteSavedTag(tag);
    }

    return Scaffold(
        appBar: CustomMenuAppbar(
          haveIcon: true,
        ),
        body: Stack(children: [
          Column(children: [
            Expanded(
                child: SingleChildScrollView(
                    child: Center(
                        child: Padding(
                            padding: EdgeInsetsGeometry.symmetric(
                                horizontal: 20, vertical: 10),
                            child: Column(children: [
                              const SizedBox(height: 50),
                              CustomTitleSection(
                                  title: 'Item Tags',
                                  toolTip: 'Add Tags to Use in Items',
                                  margin: 80),
                              const SizedBox(height: 15),
                              ...catalogueTags.map((tag) => Row(
                                    children: [
                                      Text(tag),
                                      IconButton(
                                          onPressed: () {
                                            showDialog(
                                                context: context,
                                                builder: (_) => AlertDialog(
                                                      title:
                                                          Text('Delete Tag?'),
                                                      content: Text(
                                                          'Tags will be remove from items if used'),
                                                      actions: [
                                                        CustomMenuButton(
                                                            child: 'Delete',
                                                            onPressed: () {
                                                              deleteTag(tag);
                                                              Navigator.pop(
                                                                  context);
                                                            }),
                                                        CustomMenuButton(
                                                            child: 'Cancel',
                                                            onPressed: () {
                                                              Navigator.pop(
                                                                  context);
                                                            })
                                                      ],
                                                    ));
                                          },
                                          icon: Icon(
                                            Icons.delete,
                                            color: Colors.redAccent,
                                          ))
                                    ],
                                  ))
                            ]))))),
            SafeArea(
                child: Container(
              width: double.infinity,
              decoration: BoxDecoration(color: Colors.white),
              child: CustomMenuButton(
                  child: 'Add Tag',
                  onPressed: () {
                    setState(() {
                      isEditorOpen = true;
                    });
                  }),
            ))
          ]),
          if (isEditorOpen)
            Stack(children: [
              Positioned.fill(
                  child: GestureDetector(
                onTap: () => setState(() {
                  isEditorOpen = false;
                }),
                child: Container(
                  color: const Color.fromARGB(167, 197, 197, 197),
                ),
              )),
              Center(
                  child: Container(
                width: context.screenWidth * (context.isWide ? .4 : .9),
                height: 700,
                decoration: BoxDecoration(
                    color: Colors.black,
                    border: Border.all(color: Colors.white, width: 3),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                          color: Colors.black, blurRadius: 20, spreadRadius: 2)
                    ]),
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    CustomMenuTitle(child: 'Enter New Tag'),
                    CustomMenuInput(
                        controller: tagController,
                        function: (_) {},
                        hintText: 'Tag Name Here'),
                    CustomMenuButton(
                        child: 'Add Tag',
                        onPressed: () {
                          bool found = false;
                          for (final tag in catalogueTags) {
                            if (tag == tagController.text) {
                              found = true;
                              break;
                            }
                          }
                          if (!found) {
                            (catalogueTags as List).add(tagController.text);
                            catalogueNotifier.addOrUpdateInfo(
                                'saved_tags', catalogueTags);
                            setState(() {
                              isEditorOpen = false;
                            });
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                content: Text('This Tag Already Been Used')));
                          }
                        })
                  ],
                ),
              ))
            ])
        ]));
  }
}
