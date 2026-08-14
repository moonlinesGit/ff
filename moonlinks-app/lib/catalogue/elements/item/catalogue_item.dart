import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moonlinks/catalogue/elements/catalogue_image_picker.dart';
import 'package:moonlinks/menu/elements/z_custom/custom_menu_button.dart';

class CatalogueItem extends ConsumerStatefulWidget {
  final dynamic item;
  final VoidCallback updateItem;
  final VoidCallback deleteItem;
  const CatalogueItem(
      {super.key,
      required this.item,
      required this.updateItem,
      required this.deleteItem});

  @override
  ConsumerState<CatalogueItem> createState() => _CatalogueItemState();
}

class _CatalogueItemState extends ConsumerState<CatalogueItem> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // image
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            child: widget.item['main_image_url'] != null &&
                    widget.item['main_image_url'] != ''
                ? Image.network(
                    '$customServerName${widget.item['main_image_url']}',
                    width: double.infinity,
                    height: 160,
                    fit: BoxFit.cover,
                  )
                : Container(
                    width: double.infinity,
                    height: 160,
                    color: Colors.grey.shade200,
                    child:
                        const Icon(Icons.image, size: 50, color: Colors.grey),
                  ),
          ),

          // info
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // badges row
                Row(
                  spacing: 6,
                  children: [
                    if (widget.item['is_featured'] == true)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.purple,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text('Featured',
                            style:
                                TextStyle(color: Colors.white, fontSize: 10)),
                      ),
                    if (widget.item['badges'] is Map &&
                        widget.item['badges']['new'] == true)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text('New',
                            style:
                                TextStyle(color: Colors.white, fontSize: 10)),
                      ),
                    if (widget.item['badges'] is Map &&
                        widget.item['badges']['offer']?['enabled'] == true)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                            '${widget.item['badges']['offer']['percentage']}% OFF',
                            style: const TextStyle(
                                color: Colors.white, fontSize: 10)),
                      ),
                  ],
                ),
                const SizedBox(height: 6),

                // title
                Text(
                  widget.item['title'] ?? '',
                  style: const TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w800),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),

                // description
                if (widget.item['description'] != null &&
                    widget.item['description'] != '')
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      widget.item['description'],
                      style:
                          const TextStyle(color: Colors.black54, fontSize: 12),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),

                const SizedBox(height: 8),

                // price + sku row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${widget.item['main_price'] ?? 0}',
                      style: const TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                    if (widget.item['sku'] != null && widget.item['sku'] != '')
                      Text(
                        'SKU: ${widget.item['sku']}',
                        style: const TextStyle(
                            color: Colors.black45, fontSize: 11),
                      ),
                  ],
                ),

                // tags
                if ((widget.item['tags'] as List? ?? []).isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 4,
                    runSpacing: 4,
                    children: (widget.item['tags'] as List)
                        .map((tag) => Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: Colors.black12,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(tag.toString(),
                                  style: const TextStyle(
                                      fontSize: 10, color: Colors.black54)),
                            ))
                        .toList(),
                  ),
                ],
                const SizedBox(height: 10),
                // action buttons
                Row(
                  spacing: 8,
                  children: [
                    Expanded(
                      child: CustomMenuButton(
                        child: 'Update',
                        onPressed: widget.updateItem,
                      ),
                    ),
                    Expanded(
                      child: CustomMenuButton(
                        child: 'Delete',
                        onPressed: widget.deleteItem,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
