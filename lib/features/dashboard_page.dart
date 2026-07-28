import 'package:flutter/material.dart';
import '../data/inventory_controller.dart';
import '../data/models.dart';
import 'item_details_page.dart';
import 'room_details_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key, required this.controller});

  final InventoryController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final recent = controller.items.take(5).toList();
        return Scaffold(
          appBar: AppBar(
            title: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Homix', style: TextStyle(fontWeight: FontWeight.w900)),
                Text(
                  'Everything you own. Organized.',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
                ),
              ],
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 110),
            children: [
              _Summary(controller: controller),
              const SizedBox(height: 28),
              _SectionHeader(title: 'Your rooms', count: controller.rooms.length),
              const SizedBox(height: 12),
              SizedBox(
                height: 132,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.rooms.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final room = controller.rooms[index];
                    final count = controller.itemsForRoom(room.id).length;
                    return _RoomCard(
                      room: room,
                      count: count,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => RoomDetailsPage(
                            controller: controller,
                            room: room,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 28),
              _SectionHeader(title: 'Recent items', count: controller.items.length),
              const SizedBox(height: 12),
              if (recent.isEmpty)
                const _EmptyInventory()
              else
                ...recent.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _ItemTile(
                      controller: controller,
                      item: item,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _Summary extends StatelessWidget {
  const _Summary({required this.controller});
  final InventoryController controller;

  @override
  Widget build(BuildContext context) {
    final value = controller.totalValue.toStringAsFixed(0);
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            icon: Icons.inventory_2_outlined,
            label: 'Items',
            value: '${controller.totalItems}',
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatCard(
            icon: Icons.meeting_room_outlined,
            label: 'Rooms',
            value: '${controller.rooms.length}',
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatCard(
            icon: Icons.payments_outlined,
            label: 'Value',
            value: '$value ${controller.currency}',
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 18),
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w900),
            ),
            Text(label, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.count});
  final String title;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
        ),
        const Spacer(),
        Text('$count'),
      ],
    );
  }
}

class _RoomCard extends StatelessWidget {
  const _RoomCard({
    required this.room,
    required this.count,
    required this.onTap,
  });
  final RoomModel room;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = Color(room.colorValue);
    return SizedBox(
      width: 150,
      child: Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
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
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                Text('$count items'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ItemTile extends StatelessWidget {
  const _ItemTile({required this.controller, required this.item});
  final InventoryController controller;
  final ItemModel item;

  @override
  Widget build(BuildContext context) {
    final room = controller.roomById(item.roomId);
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          child: Text(item.name.isEmpty ? '?' : item.name[0].toUpperCase()),
        ),
        title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text('${room?.name ?? 'Unknown room'} • ${item.category}'),
        trailing: Text(
          '${item.totalValue.toStringAsFixed(0)} ${controller.currency}',
        ),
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
  }
}

class _EmptyInventory extends StatelessWidget {
  const _EmptyInventory();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: 52,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 14),
            const Text(
              'Your inventory is empty',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            const Text(
              'Add your first item using the button below.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
