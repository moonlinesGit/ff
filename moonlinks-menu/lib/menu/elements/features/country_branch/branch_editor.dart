import 'package:flutter/material.dart';
import 'package:moonlinks/functions/context_extension.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_button.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_input.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_title.dart';

class BranchEditor extends StatefulWidget {
  final bool isOpen;
  final int countryId;
  final Function(int, String, String) save;
  final VoidCallback closeWidget;
  const BranchEditor(
      {super.key,
      required this.countryId,
      required this.closeWidget,
      required this.isOpen,
      required this.save});

  @override
  State<BranchEditor> createState() => _BranchEditorState();
}

class _BranchEditorState extends State<BranchEditor> {
  final formKey = GlobalKey<FormState>();
  final branchName = TextEditingController();
  final branchLink = TextEditingController();
  @override
  void dispose() {
    branchName.dispose();
    branchLink.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isOpen == false) return const SizedBox.shrink();
    return Container(
        width: context.screenWidth * (context.isWide ? .3 : .8),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white, width: 2),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                  onPressed: widget.closeWidget,
                  icon: Icon(
                    Icons.close,
                    color: Colors.white,
                  )),
            ),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(vertical: 15),
              child: Center(
                  child: Form(
                      key: formKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomMenuTitle(child: 'NEW BRANCH'),
                          const SizedBox(height: 10),
                          CustomMenuInput(
                            controller: branchName,
                            hintText: 'Enter Branch name',
                            function: (_) {},
                            validator: (value) {
                              if (value == null) {
                                return 'this field is required';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 10),
                          CustomMenuInput(
                            controller: branchLink,
                            hintText: 'Enter Branch link',
                            function: (_) {},
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'this field is required';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 10),
                          CustomMenuButton(
                              onPressed: () {
                                if (formKey.currentState!.validate()) {
                                  widget.save(widget.countryId, branchName.text,
                                      branchLink.text);
                                  branchName.clear();
                                  branchLink.clear();
                                }
                              },
                              child: 'Add Branch')
                        ],
                      ))),
            )
          ],
        ));
  }
}
