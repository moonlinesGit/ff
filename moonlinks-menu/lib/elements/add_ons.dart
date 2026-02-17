import 'package:flutter/material.dart';
import 'package:moonlinks/api/service.dart';
import 'package:moonlinks/elements/menu_add_on_calculator.dart';

class AddOns extends StatefulWidget {
  const AddOns({super.key});

  @override
  State<AddOns> createState() => _AddOnsState();
}

class _AddOnsState extends State<AddOns> {
  bool isOpen = true;
  final addOnMenu = ServiceAPI();
  dynamic addOn;
  void initializeAddOn() async {
    final response = await addOnMenu.getMenuAddOns();
    setState(() {
      addOn = response['data'];
    });
  }

  @override
  void initState() {
    super.initState();
    initializeAddOn();
  }

  @override
  Widget build(BuildContext context) {
    if (addOn == null) {
      return Center(child: CircularProgressIndicator());
    }

    if (addOn['quantity'] == null) {
      return Text("No add-on data available");
    }
    return Center(
        child: Container(
            padding: EdgeInsets.symmetric(horizontal: 5, vertical: 15),
            child: SingleChildScrollView(
                child: Column(
              spacing: 10,
              children: [
                Text('Add Ons',
                    style: TextStyle(color: Colors.purple, fontSize: 18)),
                Text('Images Added: ${addOn?['quantity'] ?? 0}',
                    style: TextStyle(color: Colors.black)),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 10,
                  children: [
                    Text(
                        'Till: ${addOn?['ends_at']?.toString().split('T').first ?? "-"}',
                        style: TextStyle(color: Colors.black)),
                    Text('Status: ${addOn?['status'] ?? "-"}',
                        style: TextStyle(color: Colors.black)),
                  ],
                ),
                /*  CustomMenuButton(
                    onPressed: () {
                      setState(() {
                        isOpen = !isOpen;
                      });
                    },
                    child: isOpen ? 'Close Add-On Viewer' : 'Edit Add-On Plan'), */
                /* isOpen
                    ? */
                MenuAddOnCalculator(
                  quantity: (addOn['quantity'] ?? 0).toDouble(),
                  itemId: addOn['stripe_payment_intent'] ?? '',
                  status: addOn['status'],
                  changedStatus: (status) {
                    setState(() {
                      addOn['status'] = status;
                    });
                  },
                )
                /*   : const SizedBox.shrink() */
              ],
            ))));
  }
}
