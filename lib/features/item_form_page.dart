import 'package:flutter/material.dart';
import '../data/inventory_controller.dart';
import '../data/models.dart';

class ItemFormPage extends StatefulWidget {
  const ItemFormPage({
    super.key,
    required this.controller,
    this.item,
    this.initialRoomId,
  });

  final InventoryController controller;
  final ItemModel? item;
  final String? initialRoomId;

  @override
  State<ItemFormPage> createState() => _ItemFormPageState();
}

class _ItemFormPageState extends State<ItemFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _category;
  late final TextEditingController _price;
  late final TextEditingController _quantity;
  late final TextEditingController _modelNumber;
  late final TextEditingController _notes;
  late String _roomId;
  DateTime? _purchaseDate;
  DateTime? _warrantyDate;

  @override
  void initState() {
    super.initState();
    final item = widget.item;
    _name = TextEditingController(text: item?.name ?? '');
    _category = TextEditingController(text: item?.category ?? '');
    _price = TextEditingController(text: item == null ? '' : '${item.price}');
    _quantity = TextEditingController(text: '${item?.quantity ?? 1}');
    _modelNumber = TextEditingController(text: item?.modelNumber ?? '');
    _notes = TextEditingController(text: item?.notes ?? '');
    _roomId = item?.roomId ??
        widget.initialRoomId ??
        widget.controller.rooms.first.id;
    _purchaseDate = item?.purchaseDate;
    _warrantyDate = item?.warrantyDate;
  }

  @override
  void dispose() {
    _name.dispose();
    _category.dispose();
    _price.dispose();
    _quantity.dispose();
    _modelNumber.dispose();
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.item != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          editing ? 'Edit item' : 'Add item',
          style: const TextStyle(fontWeight: FontWeight.w900),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            TextFormField(
              controller: _name,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Item name',
                prefixIcon: Icon(Icons.inventory_2_outlined),
              ),
              validator: (value) =>
                  value == null || value.trim().isEmpty ? 'Enter an item name' : null,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _roomId,
              decoration: const InputDecoration(
                labelText: 'Room',
                prefixIcon: Icon(Icons.meeting_room_outlined),
              ),
              items: widget.controller.rooms
                  .map(
                    (room) => DropdownMenuItem(
                      value: room.id,
                      child: Text(room.name),
                    ),
                  )
                  .toList(),
              onChanged: (value) => setState(() => _roomId = value!),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _category,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Category',
                prefixIcon: Icon(Icons.category_outlined),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _price,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: 'Price',
                      prefixIcon: const Icon(Icons.payments_outlined),
                      suffixText: widget.controller.currency,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _quantity,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Quantity',
                      prefixIcon: Icon(Icons.numbers_rounded),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _modelNumber,
              decoration: const InputDecoration(
                labelText: 'Model number',
                prefixIcon: Icon(Icons.qr_code_2_rounded),
              ),
            ),
            const SizedBox(height: 12),
            _DateField(
              label: 'Purchase date',
              value: _purchaseDate,
              onChanged: (value) => setState(() => _purchaseDate = value),
            ),
            const SizedBox(height: 12),
            _DateField(
              label: 'Warranty expiry',
              value: _warrantyDate,
              onChanged: (value) => setState(() => _warrantyDate = value),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _notes,
              minLines: 4,
              maxLines: 7,
              decoration: const InputDecoration(
                labelText: 'Notes',
                alignLabelWithHint: true,
                prefixIcon: Icon(Icons.notes_rounded),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.save_outlined),
              label: Text(editing ? 'Save changes' : 'Save item'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final item = ItemModel(
      id: widget.item?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      roomId: _roomId,
      name: _name.text.trim(),
      category: _category.text.trim().isEmpty ? 'Other' : _category.text.trim(),
      price: double.tryParse(_price.text.trim()) ?? 0,
      quantity: int.tryParse(_quantity.text.trim()) ?? 1,
      purchaseDate: _purchaseDate,
      warrantyDate: _warrantyDate,
      modelNumber: _modelNumber.text.trim(),
      notes: _notes.text.trim(),
      isFavorite: widget.item?.isFavorite ?? false,
    );

    if (widget.item == null) {
      await widget.controller.addItem(item);
    } else {
      await widget.controller.updateItem(item);
    }

    if (mounted) Navigator.pop(context);
  }
}

class _DateField extends StatelessWidget {
  const _DateField({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final DateTime? value;
  final ValueChanged<DateTime?> onChanged;

  @override
  Widget build(BuildContext context) {
    final text = value == null
        ? 'Not set'
        : '${value!.day}/${value!.month}/${value!.year}';
    return ListTile(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      tileColor:
          Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: .45),
      leading: const Icon(Icons.calendar_month_outlined),
      title: Text(label),
      subtitle: Text(text),
      trailing: value == null
          ? const Icon(Icons.chevron_right)
          : IconButton(
              onPressed: () => onChanged(null),
              icon: const Icon(Icons.close),
            ),
      onTap: () async {
        final selected = await showDatePicker(
          context: context,
          firstDate: DateTime(1990),
          lastDate: DateTime(2100),
          initialDate: value ?? DateTime.now(),
        );
        if (selected != null) onChanged(selected);
      },
    );
  }
}
