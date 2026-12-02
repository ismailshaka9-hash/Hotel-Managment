import 'package:flutter/material.dart';

import '../models/models.dart';
import '../services/hotel_repository.dart';
import '../widgets/common_widgets.dart';

class GuestsScreen extends StatefulWidget {
  const GuestsScreen({super.key, required this.repository});
  final HotelRepository repository;
  @override
  State<GuestsScreen> createState() => _GuestsScreenState();
}

class _GuestsScreenState extends State<GuestsScreen> {
  String query = '';
  Future<void> editGuest({Guest? guest}) async {
    final name = TextEditingController(text: guest?.name ?? '');
    final phone = TextEditingController(text: guest?.phone ?? '');
    final email = TextEditingController(text: guest?.email ?? '');
    final nationality = TextEditingController(text: guest?.nationality ?? '');
    final document = TextEditingController(text: guest?.document ?? '');
    final form = GlobalKey<FormState>();
    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(guest == null ? 'Register Guest' : 'Edit Guest'),
        content: Form(
          key: form,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: name,
                  validator: (v) =>
                      v == null || v.trim().isEmpty ? 'Name is required' : null,
                  decoration: const InputDecoration(labelText: 'Full name'),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: phone,
                  keyboardType: TextInputType.phone,
                  validator: (v) =>
                      v == null || v.length < 7 ? 'Valid phone required' : null,
                  decoration: const InputDecoration(labelText: 'Phone number'),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: email,
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) => v == null || !v.contains('@')
                      ? 'Valid email required'
                      : null,
                  decoration: const InputDecoration(labelText: 'Email address'),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: nationality,
                  validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  decoration: const InputDecoration(labelText: 'Nationality'),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: document,
                  validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  decoration: const InputDecoration(
                    labelText: 'ID / Passport number',
                  ),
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
                final g = Guest(
                  id: guest?.id ?? 0,
                  name: name.text,
                  phone: phone.text,
                  email: email.text,
                  nationality: nationality.text,
                  document: document.text,
                );
                guest == null
                    ? widget.repository.addGuest(g)
                    : widget.repository.updateGuest(g);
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
    final list = widget.repository.guests
        .where(
          (g) =>
              g.name.toLowerCase().contains(query) || g.phone.contains(query),
        )
        .toList();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(
              child: SearchField(
                hint: 'Search guests',
                onChanged: (v) => setState(() => query = v.toLowerCase()),
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton.icon(
              onPressed: () => editGuest(),
              icon: const Icon(Icons.person_add_alt_1),
              label: const Text('Add Guest'),
            ),
          ],
        ),
        const SizedBox(height: 14),
        for (final g in list)
          Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: CircleAvatar(child: Text(g.name.substring(0, 1))),
              title: Text(
                g.name,
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
              subtitle: Text('${g.phone}\n${g.nationality} • ${g.document}'),
              isThreeLine: true,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () => editGuest(guest: g),
                    icon: const Icon(Icons.edit_outlined),
                  ),
                  IconButton(
                    onPressed: () {
                      widget.repository.deleteGuest(g.id);
                    },
                    icon: const Icon(
                      Icons.delete_outline,
                      color: Colors.redAccent,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
