import 'package:flutter/material.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_button.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_input.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_title.dart';

class CatalogueParameterEditor extends StatefulWidget {
  final dynamic parameters;
  final String? chosenParameter;
  final Function(Map<String, dynamic> parameter) addOrUpdateParameter;
  const CatalogueParameterEditor(
      {super.key,
      required this.parameters,
      this.chosenParameter,
      required this.addOrUpdateParameter});

  @override
  State<CatalogueParameterEditor> createState() =>
      _CatalogueParameterEditorState();
}

class _CatalogueParameterEditorState extends State<CatalogueParameterEditor> {
  late TextEditingController nameController;
  late TextEditingController valueLabelController;
  late TextEditingController valueHexController;
  String selectedType = 'text';
  List<Map<String, dynamic>> values = [];
  int existingDisplayOrder = 0;
  String? errorText;
  bool isValueEditorOpen = false;
  String? editingValueId;
  String? valueErrorText;
  bool affectsPricing = true;
  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    valueLabelController = TextEditingController();
    valueHexController = TextEditingController();
    if (widget.chosenParameter != null) {
      final parameter = (widget.parameters as List).firstWhere(
        (p) => p['id'] == widget.chosenParameter,
        orElse: () => null,
      );
      if (parameter != null) {
        nameController.text = parameter['name'] ?? '';
        selectedType = parameter['type'] ?? 'text';
        affectsPricing = parameter['affects_pricing'] ?? true;
        existingDisplayOrder = parameter['display_order'] ?? 0;
        values = List<Map<String, dynamic>>.from(
          (parameter['values'] as List? ?? [])
              .map((v) => Map<String, dynamic>.from(v)),
        );
      }
    } else {
      existingDisplayOrder = (widget.parameters as List).length;
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    valueLabelController.dispose();
    valueHexController.dispose();
    super.dispose();
  }

  void _openAddValue() {
    setState(() {
      editingValueId = null;
      valueLabelController.text = '';
      valueHexController.text = '';
      valueErrorText = null;
      isValueEditorOpen = true;
    });
  }

  void _openEditValue(Map<String, dynamic> value) {
    setState(() {
      editingValueId = value['id'];
      valueLabelController.text = value['label'] ?? '';
      valueHexController.text = value['hex'] ?? '';
      valueErrorText = null;
      isValueEditorOpen = true;
    });
  }

  void _closeValueEditor() {
    setState(() {
      isValueEditorOpen = false;
      editingValueId = null;
      valueLabelController.text = '';
      valueHexController.text = '';
      valueErrorText = null;
    });
  }

  bool _isValidHex(String hex) {
    final trimmed = hex.trim();
    final hexRegex = RegExp(r'^#([A-Fa-f0-9]{6})$');
    return hexRegex.hasMatch(trimmed);
  }

  void _saveValue() {
    final label = valueLabelController.text.trim();
    if (label.isEmpty) {
      setState(() => valueErrorText = 'Label is required');
      return;
    }

    final duplicate = values.any((v) {
      if (editingValueId != null && v['id'] == editingValueId) return false;
      return (v['label'] as String).toLowerCase() == label.toLowerCase();
    });
    if (duplicate) {
      setState(() => valueErrorText = 'Value already exists');
      return;
    }

    if (selectedType == 'color') {
      final hex = valueHexController.text.trim();
      if (!_isValidHex(hex)) {
        setState(
            () => valueErrorText = 'Enter a valid hex color (e.g. #FF0000)');
        return;
      }
    }

    setState(() {
      if (editingValueId == null) {
        values.add({
          'id': 'val_${(values.length + 1).toString().padLeft(3, '0')}',
          'label': label,
          'hex':
              selectedType == 'color' ? valueHexController.text.trim() : null,
          'display_order': values.length,
        });
      } else {
        final index = values.indexWhere((v) => v['id'] == editingValueId);
        if (index != -1) {
          values[index] = {
            'id': editingValueId!,
            'label': label,
            'hex':
                selectedType == 'color' ? valueHexController.text.trim() : null,
            'display_order': values[index]['display_order'],
          };
        }
      }
    });

    _closeValueEditor();
  }

  void _deleteValue(String valueId) {
    setState(() {
      values.removeWhere((v) => v['id'] == valueId);
      for (int i = 0; i < values.length; i++) {
        values[i]['display_order'] = i;
      }
    });
  }

  void _reorderValues(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex--;
      final item = values.removeAt(oldIndex);
      values.insert(newIndex, item);
      for (int i = 0; i < values.length; i++) {
        values[i]['display_order'] = i;
      }
    });
  }

  void _saveParameter() {
    final name = nameController.text.trim();

    if (name.isEmpty) {
      setState(() => errorText = 'Parameter name is required');
      return;
    }

    final duplicate = (widget.parameters as List).any((p) {
      if (widget.chosenParameter != null && p['id'] == widget.chosenParameter) {
        return false;
      }
      return (p['name'] as String).toLowerCase() == name.toLowerCase();
    });

    if (duplicate) {
      setState(() => errorText = 'A parameter with this name already exists');
      return;
    }

    widget.addOrUpdateParameter({
      'id': widget.chosenParameter ??
          'prm_${((widget.parameters as List).length + 1).toString().padLeft(3, '0')}',
      'name': name,
      'affects_pricing': affectsPricing,
      'type': selectedType,
      'values': values,
      'display_order': existingDisplayOrder,
    });
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.chosenParameter != null;
    final sortedValues = [...values]..sort((a, b) =>
        (a['display_order'] as int).compareTo(b['display_order'] as int));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: CustomMenuTitle(
            child: isEdit ? 'Edit Parameter' : 'Add Parameter',
          ),
        ),
        const SizedBox(height: 16),

        // name
        CustomMenuInput(
          controller: nameController,
          hintText: 'Parameter name (e.g. Color, Size)',
          function: (_) {},
        ),
        const SizedBox(height: 12),
        // type dropdown
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white54),
            borderRadius: BorderRadius.circular(10),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selectedType,
              dropdownColor: const Color.fromARGB(255, 70, 70, 70),
              style: const TextStyle(color: Colors.white, fontSize: 16),
              isExpanded: true,
              items: const [
                DropdownMenuItem(value: 'text', child: Text('Text')),
                DropdownMenuItem(value: 'color', child: Text('Color')),
              ],
              onChanged: (val) {
                if (val != null) setState(() => selectedType = val);
              },
            ),
          ),
        ),
        const SizedBox(height: 16),

        // error
        if (errorText != null) ...[
          Text(errorText!,
              style: const TextStyle(color: Colors.redAccent, fontSize: 13)),
          const SizedBox(height: 8),
        ],

        const Divider(color: Colors.white24),
        const SizedBox(height: 8),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Affects pricing',
                style: TextStyle(color: Colors.white)),
            Switch(
              value: affectsPricing,
              onChanged: (val) => setState(() => affectsPricing = val),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Divider(color: Colors.white24),
        const SizedBox(height: 8),

        // values header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Values',
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16)),
            if (!isValueEditorOpen)
              TextButton.icon(
                onPressed: _openAddValue,
                icon: const Icon(Icons.add, color: Colors.white, size: 18),
                label: const Text('Add Value',
                    style: TextStyle(color: Colors.white)),
              ),
          ],
        ),
        const SizedBox(height: 8),

        // inline value editor
        if (isValueEditorOpen) ...[
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white30),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  editingValueId == null ? 'New Value' : 'Edit Value',
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 8),
                CustomMenuInput(
                  controller: valueLabelController,
                  hintText: 'Label (e.g. Red, XL)',
                  function: (_) {},
                ),
                if (selectedType == 'color') ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: CustomMenuInput(
                          controller: valueHexController,
                          hintText: 'Hex color (e.g. #FF0000)',
                          function: (_) {},
                        ),
                      ),
                      const SizedBox(width: 10),
                      // color preview
                      Builder(builder: (context) {
                        final hex = valueHexController.text.trim();
                        Color? previewColor;
                        try {
                          if (_isValidHex(hex)) {
                            previewColor = Color(
                              int.parse(hex.replaceAll('#', '0xff')),
                            );
                          }
                        } catch (_) {}
                        return Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: previewColor ?? Colors.transparent,
                            border: Border.all(color: Colors.white38),
                            borderRadius: BorderRadius.circular(6),
                          ),
                        );
                      }),
                    ],
                  ),
                  // live preview rebuild on hex change
                  ValueListenableBuilder(
                    valueListenable: valueHexController,
                    builder: (_, __, ___) => const SizedBox.shrink(),
                  ),
                ],
                if (valueErrorText != null) ...[
                  const SizedBox(height: 6),
                  Text(valueErrorText!,
                      style: const TextStyle(
                          color: Colors.redAccent, fontSize: 12)),
                ],
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: _closeValueEditor,
                      child: const Text('Cancel',
                          style: TextStyle(color: Colors.white54)),
                    ),
                    const SizedBox(width: 8),
                    CustomMenuButton(
                      child: editingValueId == null ? 'Add' : 'Update',
                      onPressed: _saveValue,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],

        // values reorderable list
        if (sortedValues.isNotEmpty)
          SizedBox(
            height: (sortedValues.length * 56.0).clamp(0, 280),
            child: ReorderableListView(
              onReorder: _reorderValues,
              children: [
                for (final value in sortedValues)
                  ListTile(
                    key: ValueKey(value['id']),
                    leading: selectedType == 'color' && value['hex'] != null
                        ? Builder(builder: (context) {
                            Color? c;
                            try {
                              c = Color(int.parse((value['hex'] as String)
                                  .replaceAll('#', '0xff')));
                            } catch (_) {}
                            return Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: c ?? Colors.transparent,
                                border: Border.all(color: Colors.white38),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            );
                          })
                        : const Icon(Icons.drag_handle,
                            color: Colors.white38, size: 20),
                    title: Text(
                      value['label'] ?? '',
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit,
                              color: Colors.white54, size: 18),
                          onPressed: () => _openEditValue(value),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete,
                              color: Colors.redAccent, size: 18),
                          onPressed: () => _deleteValue(value['id']),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),

        if (sortedValues.isEmpty && !isValueEditorOpen)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Center(
              child: Text('No values yet',
                  style: TextStyle(color: Colors.white38, fontSize: 13)),
            ),
          ),

        const SizedBox(height: 20),
        const Divider(color: Colors.white24),
        const SizedBox(height: 12),

        // save parameter
        CustomMenuButton(
          child: isEdit ? 'Update Parameter' : 'Add Parameter',
          onPressed: _saveParameter,
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}
