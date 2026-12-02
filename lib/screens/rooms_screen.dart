import 'package:flutter/material.dart';

import '../models/models.dart';
import '../services/hotel_repository.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class RoomsScreen extends StatefulWidget {
  const RoomsScreen({super.key, required this.repository});
  final HotelRepository repository;
  @override
  State<RoomsScreen> createState() => _RoomsScreenState();
}

class _RoomsScreenState extends State<RoomsScreen> {
  String query = '';
  Future<void> editRoom({Room? room}) async {
    final number = TextEditingController(text: room?.number ?? '');
    final price = TextEditingController(
      text: room?.price.toStringAsFixed(0) ?? '',
    );
    String type = room?.type ?? 'Single';
    String status = room?.status ?? 'Available';
    final form = GlobalKey<FormState>();
    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(room == null ? 'Add Room' : 'Edit Room'),
        content: Form(
          key: form,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: number,
                  validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  decoration: const InputDecoration(labelText: 'Room number'),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField(
                  value: type,
                  items: const ['Single', 'Double', 'Deluxe', 'Suite']
                      .map((v) => DropdownMenuItem(value: v, child: Text(v)))
                      .toList(),
                  onChanged: (v) => type = v!,
                  decoration: const InputDecoration(labelText: 'Room type'),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: price,
                  keyboardType: TextInputType.number,
                  validator: (v) => v == null || double.tryParse(v) == null
                      ? 'Valid price required'
                      : null,
                  decoration: const InputDecoration(
                    labelText: 'Price per night',
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField(
                  value: status,
                  items:
                      const ['Available', 'Occupied', 'Reserved', 'Maintenance']
                          .map(
                            (v) => DropdownMenuItem(value: v, child: Text(v)),
                          )
                          .toList(),
                  onChanged: (v) => status = v!,
                  decoration: const InputDecoration(labelText: 'Status'),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (form.currentState!.validate()) {
                final r = Room(
                  id: room?.id ?? 0,
                  number: number.text,
                  type: type,
                  price: double.parse(price.text),
                  status: status,
                );
                room == null
                    ? widget.repository.addRoom(r)
                    : widget.repository.updateRoom(r);
                Navigator.pop(ctx);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final list = widget.repository.rooms
        .where(
          (r) =>
              r.number.contains(query) || r.type.toLowerCase().contains(query),
        )
        .toList();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(
              child: SearchField(
                hint: 'Search rooms',
                onChanged: (v) => setState(() => query = v.toLowerCase()),
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton.icon(
              onPressed: () => editRoom(),
              icon: const Icon(Icons.add),
              label: const Text('Add Room'),
            ),
          ],
        ),
        const SizedBox(height: 14),
        for (final r in list)
          Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: AppTheme.primary.withValues(alpha: .1),
                child: const Icon(Icons.bed_outlined, color: AppTheme.primary),
              ),
              title: Text(
                'Room ${r.number}',
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
              subtitle: Text(
                '${r.type} • \$${r.price.toStringAsFixed(0)} / night',
              ),
              trailing: SizedBox(
                width: 190,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    StatusBadge(r.status),
                    IconButton(
                      onPressed: () => editRoom(room: r),
                      icon: const Icon(Icons.edit_outlined),
                    ),
                    IconButton(
                      onPressed: () => showDialog(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: const Text('Delete Room'),
                          content: const Text('Delete this room record?'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(ctx),
                              child: const Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () {
                                widget.repository.deleteRoom(r.id);
                                Navigator.pop(ctx);
                              },
                              child: const Text('Delete'),
                            ),
                          ],
                        ),
                      ),
                      icon: const Icon(
                        Icons.delete_outline,
                        color: Colors.redAccent,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
