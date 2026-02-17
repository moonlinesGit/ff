import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:moonlinks/functions/context_extension.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_button.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_input.dart';
import 'package:moonlinks/menu/utils/menu_provider.dart';

class SocialMediaEditor extends ConsumerStatefulWidget {
  final VoidCallback closeEditor;
  const SocialMediaEditor({super.key, required this.closeEditor});

  @override
  ConsumerState<SocialMediaEditor> createState() => _SocialMediaEditorState();
}

class _SocialMediaEditorState extends ConsumerState<SocialMediaEditor> {
  String? icon;
  List<String> icons = [];
  final _mediaUrl = TextEditingController();
  @override
  void initState() {
    super.initState();
    icons = List<String>.from(ref.read(menuProvider)['assets']['media']);
  }

  void saveMedia() {
    final media = ref.read(menuProvider)['payload']['social_media'];
    List<dynamic> existingMedia = media['media'];
    if (icon != '' && _mediaUrl.text.isNotEmpty) {
      existingMedia.add({'icon': icon, 'url': _mediaUrl.text});
      ref.read(menuProvider.notifier).addOrUpdateInfo(
          'social_media', {'enabled': true, 'media': existingMedia});
      widget.closeEditor();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content:
              Text('Please make sure to have inserted an iocon and its URL')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        width: context.screenWidth * (context.isWide ? .3 : .8),
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
            border: Border.all(color: Colors.white, width: 2),
            borderRadius: BorderRadius.circular(30)),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                  onPressed: widget.closeEditor,
                  icon: Icon(
                    Icons.close_outlined,
                    color: Colors.white,
                  )),
            ),
            Row(
              spacing: 10,
              children: [
                //icon list
                Expanded(
                    flex: 2,
                    child: Container(
                      height: 50,
                      padding:
                          EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: Colors.purple, width: 2),
                      ),
                      child: DropdownButtonFormField<String>(
                          value: icon,
                          isDense: true,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                            isCollapsed: true,
                          ),
                          itemHeight: 80,
                          selectedItemBuilder: (context) {
                            return icons.map((fileName) {
                              return Center(
                                  child: SizedBox(
                                width: 60,
                                child: SvgPicture.network(
                                  'https://cdn.moonlinks.me/media/$fileName',
                                  fit: BoxFit.contain,
                                ),
                              ));
                            }).toList();
                          },
                          items: icons.map((fileName) {
                            return DropdownMenuItem<String>(
                                value: fileName,
                                child: Center(
                                    child: SvgPicture.network(
                                  'https://cdn.moonlinks.me/media/$fileName',
                                  fit: BoxFit.contain,
                                )));
                          }).toList(),
                          onChanged: (value) => setState(() {
                                icon = value;
                              }),
                          icon: Icon(Icons.arrow_drop_down_circle_outlined,
                              color: Colors.purple),
                          focusColor: Colors.purple),
                    )),

                //url input
                Expanded(
                  flex: 4,
                  child: CustomMenuInput(
                    function: (_) {},
                    hintText: 'LINK URL',
                    controller: _mediaUrl,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please Fill Media URL';
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
            CustomMenuButton(onPressed: saveMedia, child: "Save Media")
          ],
        ));
  }
}
