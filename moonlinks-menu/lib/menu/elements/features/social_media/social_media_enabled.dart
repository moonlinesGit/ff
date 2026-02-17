import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:moonlinks/functions/context_extension.dart';
import 'package:moonlinks/menu/elements/features/social_media/social_media_editor.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_button.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_checkbox.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_title_section.dart';
import 'package:moonlinks/menu/utils/menu_provider.dart';

class SocialMediaEnabled extends ConsumerStatefulWidget {
  const SocialMediaEnabled({super.key});

  @override
  ConsumerState<SocialMediaEnabled> createState() => _SocialMediaEnabledState();
}

class _SocialMediaEnabledState extends ConsumerState<SocialMediaEnabled> {
  bool editorOpen = false;

  void deleteLink(int index) {
    final mediaState = ref.read(menuProvider)['payload']['social_media'];
    final medias = List.from(mediaState['media']);
    medias.removeAt(index);

    ref.read(menuProvider.notifier).addOrUpdateInfo(
        'social_media', {'enabled': mediaState['enabled'], 'media': medias});
  }

  @override
  Widget build(BuildContext context) {
    final mediaNumber = ref.watch(menuProvider)['features']['social_media'];
    final mediaState = ref.watch(menuProvider)['payload']['social_media'];
    final medias = mediaState['media'];
    bool activated = mediaState['enabled'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CustomTitleSection(
          margin: 120,
          title: 'Social media',
          toolTip: 'Add your social media links',
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomMenuCheckbox(
                value: activated,
                onChanged: (val) {
                  setState(() {
                    activated = val;
                  });
                  ref.read(menuProvider.notifier).addOrUpdateInfo(
                      'social_media', {'enabled': activated, 'media': medias});
                }),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          'Used: ${medias.length}/$mediaNumber',
          style: TextStyle(
              color: medias.length == mediaNumber
                  ? Colors.yellowAccent
                  : Colors.greenAccent),
        ),
        const SizedBox(height: 10),
        ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(20),
            child: Stack(
              children: [
                SingleChildScrollView(
                  child: Column(
                    spacing: 10,
                    children: [
                      if (medias.length < mediaNumber && !editorOpen)
                        CustomMenuButton(
                            onPressed: () {
                              setState(() {
                                editorOpen = true;
                              });
                            },
                            child: 'ADD LINK'),
                      if (editorOpen)
                        SocialMediaEditor(
                          closeEditor: () => setState(() {
                            editorOpen = false;
                          }),
                        ),
                      Container(
                          height: 200,
                          width:
                              context.screenWidth * (context.isWide ? 0.4 : .8),
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20)),
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                ...medias.asMap().entries.map((entry) {
                                  final key = entry.key;
                                  final value = entry.value;
                                  return Container(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 20),
                                      width: context.screenWidth *
                                          (context.isWide ? .4 : .8),
                                      decoration: BoxDecoration(
                                          border: Border(
                                              bottom: BorderSide(
                                                  color: Colors.black,
                                                  width: 2))),
                                      child: Column(
                                        spacing: 5,
                                        children: [
                                          Row(spacing: 10, children: [
                                            IconButton(
                                                onPressed: () =>
                                                    deleteLink(key),
                                                icon: Icon(
                                                  Icons.delete_outline_rounded,
                                                  color: Colors.purple,
                                                )),
                                            SvgPicture.network(
                                              'https://cdn.moonlinks.me/media/${value['icon']}',
                                              width: 50,
                                              height: 50,
                                              fit: BoxFit.cover,
                                            )
                                          ]),
                                          Text(value['url'],
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 14))
                                        ],
                                      ));
                                }),
                              ],
                            ),
                          )),
                    ],
                  ),
                ),
                if (!activated)
                  Positioned.fill(
                      child: Stack(
                    children: [
                      Container(
                        color: const Color.fromARGB(120, 155, 39, 176),
                      ),
                      BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                        child: Container(
                          color: Colors.transparent,
                        ),
                      )
                    ],
                  ))
              ],
            ))
      ],
    );
  }
}
