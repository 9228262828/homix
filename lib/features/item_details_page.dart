import 'package:flutter/material.dart';
import '../data/inventory_controller.dart';
import '../data/models.dart';
import 'item_form_page.dart';

class ItemDetailsPage extends StatelessWidget {
  const ItemDetailsPage({
    super.key,
    required this.controller,
    required this.item,
  });

  final InventoryController controller;
  final ItemModel item;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final current = controller.items.cast<ItemModel?>().firstWhere(
              (e) => e?.id == item.id,
              orElse: () => item,
            ) ??
            item;
        final room = controller.roomById(current.roomId);

        return Scaffold(
          appBar: AppBar(
            title: const Text('Item details'),
            actions: [
              IconButton(
                onPressed: () => controller.toggleFavorite(current),
                icon: Icon(
                  current.isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                ),
              ),
              IconButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ItemFormPage(
                      controller: controller,
                      item: current,
                    ),
                  ),
                ),
                icon: const Icon(Icons.edit_outlined),
              ),
              PopupMenuButton<String>(
                onSelected: (value) async {
                  if (value == 'delete') {
                    await controller.deleteItem(current.id);
                    if (context.mounted) Navigator.pop(context);
                  }
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(
                    value: 'delete',
                    child: Text('Delete item'),
                  ),
                ],
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Container(
                height: 190,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Center(
                  child: Text(
                    current.name.isEmpty ? '?' : current.name[0].toUpperCase(),
                    style: TextStyle(
                      fontSize: 72,
                      fontWeight: FontWeight.w900,
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Text(
                current.name,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
              ),
              const SizedBox(height: 4),
              Text('${room?.name ?? 'Unknown room'} • ${current.category}'),
              const SizedBox(height: 20),
              Card(
                child: Column(
                  children: [
                    _Detail(
                      icon: Icons.payments_outlined,
                      title: 'Value',
                      value:
                          '${current.totalValue.toStringAsFixed(2)} ${controller.currency}',
                    ),
                    _Detail(
                      icon: Icons.numbers_rounded,
                      title: 'Quantity',
                      value: '${current.quantity}',
                    ),
                    _Detail(
                      icon: Icons.qr_code_2_rounded,
                      title: 'Model number',
                      value: current.modelNumber.isEmpty ? 'Not set' : current.modelNumber,
                    ),
                    _Detail(
                      icon: Icons.calendar_month_outlined,
                      title: 'Purchase date',
                      value: _date(current.purchaseDate),
                    ),
                    _Detail(
                      icon: Icons.verified_outlined,
                      title: 'Warranty expiry',
                      value: _date(current.warrantyDate),
                    ),
                  ],
                ),
              ),
              if (current.notes.isNotEmpty) ...[
                const SizedBox(height: 20),
                Text(
                  'Notes',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Text(current.notes),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  String _date(DateTime? value) =>
      value == null ? 'Not set' : '${value.day}/${value.month}/${value.year}';
}

class _Detail extends StatelessWidget {
  const _Detail({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: Flexible(
        child: Text(
          value,
          textAlign: TextAlign.end,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
