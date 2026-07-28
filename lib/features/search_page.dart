import 'package:flutter/material.dart';
import '../data/inventory_controller.dart';
import 'item_details_page.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key, required this.controller});
  final InventoryController controller;

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        final normalized = query.trim().toLowerCase();
        final results = widget.controller.items.where((item) {
          if (normalized.isEmpty) return true;
          final room = widget.controller.roomById(item.roomId);
          return item.name.toLowerCase().contains(normalized) ||
              item.category.toLowerCase().contains(normalized) ||
              item.modelNumber.toLowerCase().contains(normalized) ||
              (room?.name.toLowerCase().contains(normalized) ?? false);
        }).toList();

        return Scaffold(
          appBar: AppBar(
            title: const Text('Search', style: TextStyle(fontWeight: FontWeight.w900)),
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: SearchBar(
                  hintText: 'Search items, rooms or categories',
                  leading: const Icon(Icons.search),
                  onChanged: (value) => setState(() => query = value),
                ),
              ),
              Expanded(
                child: results.isEmpty
                    ? const Center(child: Text('No matching items found.'))
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 110),
                        itemCount: results.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final item = results[index];
                          final room = widget.controller.roomById(item.roomId);
                          return Card(
                            child: ListTile(
                              leading: CircleAvatar(
                                child: Text(item.name[0].toUpperCase()),
                              ),
                              title: Text(
                                item.name,
                                style: const TextStyle(fontWeight: FontWeight.w700),
                              ),
                              subtitle: Text(
                                '${room?.name ?? 'Unknown room'} • ${item.category}',
                              ),
                              trailing: const Icon(Icons.chevron_right_rounded),
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => ItemDetailsPage(
                                    controller: widget.controller,
                                    item: item,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
