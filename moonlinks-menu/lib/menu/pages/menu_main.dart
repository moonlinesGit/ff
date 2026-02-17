import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moonlinks/functions/secure_storage.dart';
import 'package:moonlinks/main.dart';
import 'package:moonlinks/menu/api/menu.dart';
import 'package:moonlinks/menu/elements/features/analytics/analytics_enabled.dart';
import 'package:moonlinks/menu/elements/features/analytics/analytics_not_enabled.dart';
import 'package:moonlinks/menu/elements/features/animation/animation_enabled.dart';
import 'package:moonlinks/menu/elements/features/animation/animation_not_enabled.dart';
import 'package:moonlinks/menu/elements/menu_font_selector.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_banner.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_color_picker.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_divider.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_google_acc.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_loader.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_input.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_logo.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_appbar.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_button.dart';
import 'package:moonlinks/menu/elements/features/country_branch/country_branch_enabled.dart';
import 'package:moonlinks/menu/elements/features/country_branch/country_branch_not_enabled.dart';
import 'package:moonlinks/menu/elements/features/feedback/feedback_enabled.dart';
import 'package:moonlinks/menu/elements/features/feedback/feedback_not_enabled.dart';
import 'package:moonlinks/menu/elements/features/openclose/openclose_enabled.dart';
import 'package:moonlinks/menu/elements/features/openclose/openclose_not_enabled.dart';
import 'package:moonlinks/menu/elements/features/social_media/social_media_enabled.dart';
import 'package:moonlinks/menu/elements/features/social_media/social_media_not_enabled.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_publishbar.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_title.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_offer.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_ordering_system.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_title_section.dart';
import 'package:moonlinks/menu/pages/menu_categories.dart';
import 'package:moonlinks/menu/utils/menu_provider.dart';

class MenuMain extends ConsumerStatefulWidget {
  final int subscribedServiceId;
  const MenuMain({super.key, required this.subscribedServiceId});
  @override
  ConsumerState<MenuMain> createState() => _MenuMainState();
}

class _MenuMainState extends ConsumerState<MenuMain> {
  final menuService = MenuService();

  dynamic deepNormalize(dynamic value) {
    if (value is Map) {
      return Map<String, dynamic>.fromEntries(
        value.entries.map(
          (e) => MapEntry(
            e.key.toString(),
            deepNormalize(e.value),
          ),
        ),
      );
    }

    if (value is List) {
      return value.map(deepNormalize).toList();
    }

    return value;
  }

  TextEditingController nameController = TextEditingController();
  TextEditingController bioController = TextEditingController();
  String bioText = '';

  Future<void> _initMenuHive() async {
    //await initMenuHive();
    final notifier = ref.read(menuProvider.notifier);
    String? token = await readToken();

    final snapshot =
        await menuService.getMenuSnapshot(token!, widget.subscribedServiceId);
    final rawPayload = snapshot['snapshot']['payload'];

    if (rawPayload == null) return;
    final addOnsResponse = await menuService.getAddOns();
    final addOns = addOnsResponse['data'];
    notifier.setAddOns({
      'quantity': addOns['quantity'],
      'status': addOns['status'],
      'ends_at': addOns['ends_at'].toString().split('T').first
    });
    dynamic decoded =
        rawPayload is String ? jsonDecode(rawPayload) : rawPayload;

    final Map<String, dynamic> payload =
        deepNormalize(decoded) as Map<String, dynamic>;
    ref.read(menuProvider.notifier).updateMenu(payload);
    ref.read(menuProvider.notifier).updateName(snapshot['name']);

    await notifier.updateMeta('sameAsDatabase', true);
    final features = snapshot['features'];
    final featureMap = {
      for (var f in features) f['feature_key'].toString(): f['feature_value']
    };

    if (features != null) {
      notifier.updateFeatures(featureMap);
    }

    final assets = await menuService.getAssets();
    notifier.updateAssets(assets);
    await notifier.checkItems();

    bioText = payload['bio'] ?? '';
    bioController.text = bioText;
    nameController.text = snapshot['name'] ?? '';
    if (notifier.canUseFeature('analytics')) {
      notifier.addOrUpdateInfo('analytics', 1);
    } else {
      notifier.addOrUpdateInfo('analytics', 0);
    }
  }

  final formKey = GlobalKey<FormState>();

  TextEditingController currencyController = TextEditingController();
  TextEditingController langController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _initMenuHive();

    ref.listenManual<Map<String, dynamic>>(menuProvider, (prev, next) {
      final payload = next['payload'];
      if (payload == null) return;

      currencyController.text = payload['currency'] ?? '';
      langController.text = payload['main_lang'] ?? '';
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    currencyController.dispose();
    langController.dispose();
    bioController.dispose();
    super.dispose();
  }

  void setName(String name) async {
    try {
      if (formKey.currentState!.validate()) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Checking inputs...')),
        );
        final response = await menuService.setName(name);
        final text = response['message'];
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(text)),
        );
        if (response['status'] == 200) {
          await ref.read(menuProvider.notifier).updateName(name);
        }
      }
    } catch (e) {
      throw Exception('couldnt set name: $e');
    }
  }

  void goHome() {
    final sameAsDatabase =
        ref.read(menuProvider)['meta']['sameAsDatabase'] ?? false;
    sameAsDatabase
        ? Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Main(),
            ))
        : showDialog(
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
                    child: CustomMenuTitle(child: 'Unsaved Changes')),
                content: Text(
                    'You have unsaved changes. What would you like to do?'),
                actions: [
                  CustomMenuButton(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => Main()),
                      );
                    },
                    child: 'Leave Anyway',
                  ),
                  CustomMenuButton(
                      onPressed: () {
                        //publishChanges();
                        Navigator.pop(context);
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => Main()),
                        );
                      },
                      child: 'Publish & Exit'),
                ],
              );
            },
          );
  }

  @override
  Widget build(BuildContext context) {
    final menuState = ref.watch(menuProvider);
    final menuNotifier = ref.read(menuProvider.notifier);

    Map<String, dynamic> cloneMap(Map<String, dynamic> map) {
      return jsonDecode(jsonEncode(map)) as Map<String, dynamic>;
    }

    final menuName = menuState['name'] ?? '';
    final link = menuName.isNotEmpty
        ? '$menuName.menu.moonlinks.me'
        : 'menu.moonlinks.me';
    return Scaffold(
        appBar: CustomMenuAppbar(
          haveIcon: false,
        ),
        body: Column(children: [
          Expanded(
              child: SingleChildScrollView(
            child: Center(
                child: Padding(
              padding:
                  EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                children: [
                  const SizedBox(height: 50),
                  CustomTitleSection(
                      title: 'name',
                      toolTip:
                          'Name Should Be Unique \n Name Changed => QR Should Be Changed',
                      margin: 80),
                  const SizedBox(
                    height: 15,
                  ),
                  Form(
                      key: formKey,
                      child: Column(
                        children: [
                          CustomMenuInput(
                            function: (val) {},
                            hintText: 'Your Resto Name',
                            controller: nameController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "This field is required";
                              }
                              if (value.contains(RegExp(r'[^A-Za-z0-9-]'))) {
                                return "name shouldnt contain other than alphabetics, numbers and -";
                              }
                              return null;
                            },
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                          CustomMenuButton(
                              onPressed: () => setName(nameController.text),
                              child: 'set name'),
                        ],
                      )),
                  const CustomDivider(),
                  //logo section
                  CustomTitleSection(
                    margin: 80,
                    title: 'logo',
                    toolTip: 'add your logo',
                  ),

                  const SizedBox(
                    height: 15,
                  ),
                  CustomLogo(
                      logo: menuState['payload']['logo'],
                      logoChange: (newLogo) async {
                        menuNotifier.addOrUpdateInfo('logo', newLogo);
                        //await menuNotifier.imageCounter();
                      }),
                  const CustomDivider(),
                  //bio section
                  CustomTitleSection(
                    margin: 80,
                    title: 'bio',
                    toolTip: 'add your bio',
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  CustomMenuInput(
                    controller: bioController,
                    function: (value) {
                      menuNotifier.addOrUpdateInfo('bio', value);
                    },
                    hintText: 'Bio',
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  const CustomDivider(),
                  //banner section
                  CustomTitleSection(
                    margin: 90,
                    title: 'banner',
                    toolTip: 'add your restaurant banner',
                  ),

                  const SizedBox(
                    height: 15,
                  ),
                  CustomBanner(
                      banner: menuState['payload']['banner'],
                      bannerChange: (newBanner) async {
                        menuNotifier.addOrUpdateInfo('banner', newBanner);
                        //await menuNotifier.imageCounter();
                      }),
                  const CustomDivider(),
                  //inner-banner section
                  CustomTitleSection(
                    margin: 120,
                    title: 'inner banner',
                    toolTip: 'add category and items banner',
                  ),

                  const SizedBox(
                    height: 15,
                  ),
                  CustomBanner(
                      banner: menuState['payload']['inner-banner'],
                      bannerChange: (newBanner) async {
                        menuNotifier.addOrUpdateInfo('inner-banner', newBanner);
                        //await menuNotifier.imageCounter();
                      }),
                  const CustomDivider(),
                  //loader
                  CustomTitleSection(
                    margin: 80,
                    title: 'loader',
                    toolTip: 'add a loader for better performance',
                  ),

                  const SizedBox(height: 15),
                  CustomLoader(
                      loader: menuState['payload']['loader'],
                      loaderChange: (newLoader) async {
                        menuNotifier.addOrUpdateInfo('loader', newLoader);
                        //await menuNotifier.imageCounter();
                      }),
                  const CustomDivider(),
                  //offer
                  CustomTitleSection(
                    margin: 80,
                    title: 'offer',
                    toolTip:
                        'add your current offer / news \n Aspect Ratio: 468 x 585',
                  ),

                  const SizedBox(height: 15),
                  CustomOffer(
                      offer: menuState['payload']['offer'],
                      offerChange: (newOffer) async {
                        menuNotifier.addOrUpdateInfo('offer', newOffer);
                        //await menuNotifier.imageCounter();
                      }),
                  const CustomDivider(),
                  //color section
                  CustomTitleSection(
                    margin: 110,
                    title: 'Main Colors',
                    toolTip: 'This section lets you customize menu colors',
                  ),

                  const SizedBox(
                    height: 15,
                  ),
                  Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    alignment: WrapAlignment.center,
                    children: [
                      CustomColorPicker(
                          text: 'Primary',
                          color: menuState['payload']['design']
                              ['primary-color'],
                          newColor: (newColor) {
                            final design =
                                cloneMap(menuState['payload']['design']);
                            design['primary-color'] = newColor;

                            menuNotifier.addOrUpdateInfo('design', design);
                          }),
                      CustomColorPicker(
                          text: 'Secondary',
                          color: menuState['payload']['design']
                              ['secondary-color'],
                          newColor: (newColor) {
                            final design =
                                cloneMap(menuState['payload']['design']);
                            design['secondary-color'] = newColor;

                            menuNotifier.addOrUpdateInfo('design', design);
                          }),
                      CustomColorPicker(
                          text: 'Title',
                          color: menuState['payload']['design']['title-color'],
                          newColor: (newColor) {
                            final design =
                                cloneMap(menuState['payload']['design']);
                            design['title-color'] = newColor;

                            menuNotifier.addOrUpdateInfo('design', design);
                          }),
                      CustomColorPicker(
                          text: 'Text',
                          color: menuState['payload']['design']['text-color'],
                          newColor: (newColor) {
                            final design =
                                cloneMap(menuState['payload']['design']);
                            design['text-color'] = newColor;

                            menuNotifier.addOrUpdateInfo('design', design);
                          }),
                    ],
                  ),
                  const CustomDivider(),
                  //currency
                  CustomMenuTitle(child: 'CURRENCY'),
                  const SizedBox(height: 15),

                  CustomMenuInput(
                    controller: currencyController,
                    function: (value) {
                      menuNotifier.addOrUpdateInfo('currency', value);
                    },
                    hintText: 'Enter currency (e.g. USD)',
                    tooltipMessage: 'Currency will apply on all item prices',
                  ),
                  const CustomDivider(),
                  //language
                  /*  CustomMenuTitle(child: 'MAIN LANGUAGE'),
                  const SizedBox(height: 15),

                  CustomMenuInput(
                    controller: langController,
                    function: (value) {
                      menuNotifier.addOrUpdateInfo('main_lang', value);
                    },
                    hintText: 'Main Language',
                    tooltipMessage:
                        'Main Language is used for future analytics',
                  ),

                  const CustomDivider(),*/
                  //font selector widget
                  MenuFontSelector(
                    function: (value) async {
                      await menuNotifier.addOrUpdateInfo('font', value);
                      ref.read(menuProvider)['payload']['font'];
                    },
                  ),
                  const CustomDivider(),
                  //category button
                  CustomMenuButton(
                      fontSize: 30,
                      onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MenuCategories(),
                          )),
                      child: "Categories"),
                  const SizedBox(height: 15),
                  Text(
                    'Click to View & Add Categories, Subcategories, and Items',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontSize: 15),
                  ),
                  const CustomDivider(),
                  //ordering system
                  CustomTitleSection(
                    margin: 110,
                    title: 'Ordering',
                    toolTip: 'This section lets you enable online ordering',
                  ),
                  const SizedBox(height: 15),
                  CustomOrderingSystem(
                    countryCode: menuState['payload']['order']['countryCode'],
                    countryISO: menuState['payload']['order']['countryISOCode'],
                    phoneNumber: menuState['payload']['order']['number'],
                    onNumChange: (phoneData) {
                      menuNotifier.addOrUpdateInfo('order', {
                        'countryCode': phoneData.countryCode,
                        'countryISOCode': phoneData.countryISO,
                        'number': phoneData.number,
                        'platforms': []
                      });
                    },
                  ),
                  const CustomDivider(),
                  //Google account
                  CustomTitleSection(
                    margin: 130,
                    title: 'Google Account',
                    toolTip:
                        'This section lets you add your location / business account',
                  ),
                  const SizedBox(height: 15),
                  CustomGoogleAcc(
                    mainAcc: menuState['payload']['google'],
                    onChange: (value) {
                      menuNotifier.addOrUpdateInfo('google', value);
                    },
                  ),
                  const CustomDivider(),
                  //featuresCheck
                  //feedback
                  menuNotifier.canUseFeature('feedback_enabled')
                      ? FeedbackEnabled()
                      : FeedbackNotEnabled(),
                  const CustomDivider(),
                  //openclose
                  menuNotifier.canUseFeature('openclose_enabled')
                      ? OpencloseEnabled()
                      : OpencloseNotEnabled(),
                  const CustomDivider(),
                  //country branches
                  menuNotifier.canUseFeature('country_branch_enabled')
                      ? CountryBranchEnabled()
                      : CountryBranchNotEnabled(),
                  const CustomDivider(),
                  //social media icons
                  menuNotifier.getFeatureLimit('social_media') != 0
                      ? SocialMediaEnabled()
                      : SocialMediaNotEnabled(),
                  const CustomDivider(),
                  //Animation
                  menuNotifier.canUseFeature('animation')
                      ? AnimationEnabled(
                          animationChange: (value) async {
                            await menuNotifier.addOrUpdateInfo(
                                'animation', value);
                          },
                        )
                      : AnimationNotEnabled(),
                  const CustomDivider(),
                  //Analytics
                  menuNotifier.canUseFeature('analytics')
                      ? AnalyticsEnabled()
                      : AnalyticsNotEnabled(),
                  const CustomDivider(),
                  //Categories - Home

                  CustomMenuButton(
                    onPressed: goHome,
                    child: "Go Home",
                    fontSize: 20,
                  ),
                  const SizedBox(height: 50),
                ],
              ),
            )),
          )),
          CustomMenuPublishbar(
              show: !menuState['meta']['isPublished'],
              link: link,
              onPublish: () async {
                final result = await menuService.publish(
                    widget.subscribedServiceId, menuState['payload']);
                if (result['message'] == 'menu successfully published') {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Center(child: Text('${result['message']}'))));
                }
              })
        ]));
  }
}
