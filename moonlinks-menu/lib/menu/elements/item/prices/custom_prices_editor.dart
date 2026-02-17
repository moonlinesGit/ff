import 'package:flutter/material.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_button.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_input.dart';
import 'package:uuid/uuid.dart';

class CustomPricesEditor extends StatefulWidget {
  final bool isOpen;
  final dynamic price;
  final Function(Map<String, dynamic>) onSave;
  const CustomPricesEditor(
      {super.key, required this.isOpen, this.price, required this.onSave});

  @override
  State<CustomPricesEditor> createState() => _CustomPricesEditorState();
}

class _CustomPricesEditorState extends State<CustomPricesEditor> {
  late TextEditingController label;
  late TextEditingController amount;
  @override
  void initState() {
    super.initState();
    label = TextEditingController(
        text: widget.price != null ? widget.price['label'] ?? '' : '');
    amount = TextEditingController(
        text: widget.price != null ? widget.price['amount'] ?? '' : '');
  }

  void savePrice() {
    if (label.text.trim().isEmpty || amount.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Cant Leave Empty Fields')));
      return;
    }
    final newPrice = {
      'uuid': widget.price?['uuid'] ?? 'price-${Uuid().v4()}',
      'label': label.text.trim(),
      'amount': amount.text.trim()
    };
    widget.onSave(newPrice);
    label.clear();
    amount.clear();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isOpen) return const SizedBox.shrink();
    final isNew = widget.price == null;
    return Container(
      constraints: const BoxConstraints(
        maxWidth: 400, // prevent infinite width on web
      ),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
          color: Colors.black,
          border: Border.all(color: Colors.purple, width: 2),
          borderRadius: BorderRadius.circular(30)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 10,
        children: [
          CustomMenuInput(
              controller: label,
              hintText: 'Enter Price Label',
              function: (_) {}),
          CustomMenuInput(
              controller: amount,
              hintText: 'Enter Price Amount',
              function: (_) {}),
          CustomMenuButton(onPressed: savePrice, child: isNew ? 'Add' : 'Edit')
        ],
      ),
    );
  }
}
