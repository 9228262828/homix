import 'package:flutter/material.dart';
import '../data/inventory_controller.dart';
import '../data/models.dart';
import 'item_details_page.dart';
import 'item_form_page.dart';

class RoomDetailsPage extends StatelessWidget {
  const RoomDetailsPage({
    super.key,
    required this.controller,
    required this.room,
  });

  final InventoryController controller;
  final RoomModel room;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final items = controller.itemsForRoom(room.id);
        return Scaffold(
          appBar: AppBar(
            title: Text(room.name, style: const TextStyle(fontWeight: FontWeight.w900)),
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => ItemFormPage(
                  controller: controller,
                  initialRoomId: room.id,
                ),
              ),
            ),
            icon: const Icon(Icons.add),
            label: const Text('Add item'),
          ),
          body: items.isEmpty
              ? const Center(child: Text('No items in this room yet.'))
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(item.name[0].toUpperCase()),
                        ),
                        title: Text(
                          item.name,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: Text('${item.category} • Qty ${item.quantity}'),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => ItemDetailsPage(
                              controller: controller,
                              item: item,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}
