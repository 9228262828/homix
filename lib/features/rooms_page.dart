import 'package:flutter/material.dart';
import '../data/inventory_controller.dart';
import '../data/models.dart';
import 'room_details_page.dart';

class RoomsPage extends StatelessWidget {
  const RoomsPage({super.key, required this.controller});
  final InventoryController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Rooms', style: TextStyle(fontWeight: FontWeight.w900)),
            actions: [
              IconButton(
                onPressed: () => _showRoomDialog(context),
                icon: const Icon(Icons.add_rounded),
                tooltip: 'Add room',
              ),
            ],
          ),
          body: GridView.builder(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 110),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.12,
            ),
            itemCount: controller.rooms.length,
            itemBuilder: (context, index) {
              final room = controller.rooms[index];
              final count = controller.itemsForRoom(room.id).length;
              final color = Color(room.colorValue);
              return Card(
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => RoomDetailsPage(
                        controller: controller,
                        room: room,
                      ),
                    ),
                  ),
                  onLongPress: () => _showRoomActions(context, room),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundColor: color.withValues(alpha: .14),
                          child: Icon(
                            IconData(room.iconCodePoint, fontFamily: 'MaterialIcons'),
                            color: color,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          room.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Text('$count items'),
                      ],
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

  Future<void> _showRoomDialog(BuildContext context) async {
    final nameController = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('New room'),
        content: TextField(
          controller: nameController,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(labelText: 'Room name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, nameController.text.trim()),
            child: const Text('Add'),
          ),
        ],
      ),
    );

    if (result == null || result.isEmpty) return;
    final colors = [0xFF0E6F79, 0xFFE07A5F, 0xFF6C63A8, 0xFF3D8B5C];
    await controller.addRoom(
      RoomModel(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        name: result,
        iconCodePoint: Icons.home_outlined.codePoint,
        colorValue: colors[controller.rooms.length % colors.length],
      ),
    );
  }

  Future<void> _showRoomActions(BuildContext context, RoomModel room) async {
    final action = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.delete_outline),
              title: const Text('Delete room'),
              subtitle: const Text('Items inside this room will also be deleted.'),
              onTap: () => Navigator.pop(context, 'delete'),
            ),
          ],
        ),
      ),
    );

    if (action == 'delete' && context.mounted) {
      final confirm = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Delete ${room.name}?'),
          content: const Text(
            'This cannot be undone. Every item stored in this room will be removed.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Delete'),
            ),
          ],
        ),
      );
      if (confirm == true) await controller.deleteRoom(room.id);
    }
  }
}
