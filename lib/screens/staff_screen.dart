import 'package:flutter/material.dart';

import '../models/models.dart';
import '../services/hotel_repository.dart';

class StaffScreen extends StatefulWidget {
  const StaffScreen({super.key, required this.repository});
  final HotelRepository repository;
  @override
  State<StaffScreen> createState() => _StaffScreenState();
}

class _StaffScreenState extends State<StaffScreen> {
  Future<void> editStaff({Staff? member}) async {
    final name = TextEditingController(text: member?.name ?? '');
    final phone = TextEditingController(text: member?.phone ?? '');
    final position = TextEditingController(text: member?.position ?? '');
    final salary = TextEditingController(
      text: member?.salary.toStringAsFixed(0) ?? '',
    );
    final form = GlobalKey<FormState>();

    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(member == null ? 'Add Employee' : 'Edit Employee'),
        content: Form(
          key: form,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: name,
                validator: (value) =>
                    value == null || value.isEmpty ? 'Required' : null,
                decoration: const InputDecoration(labelText: 'Employee name'),
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: phone,
                validator: (value) =>
                    value == null || value.isEmpty ? 'Required' : null,
                decoration: const InputDecoration(labelText: 'Phone number'),
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: position,
                validator: (value) =>
                    value == null || value.isEmpty ? 'Required' : null,
                decoration: const InputDecoration(labelText: 'Position'),
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: salary,
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value == null || double.tryParse(value) == null
                    ? 'Valid salary required'
                    : null,
                decoration: const InputDecoration(labelText: 'Salary'),
              ),
            ],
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
                final staffMember = Staff(
                  id: member?.id ?? 0,
                  name: name.text,
                  phone: phone.text,
                  position: position.text,
                  salary: double.parse(salary.text),
                );
                member == null
                    ? widget.repository.addStaff(staffMember)
                    : widget.repository.updateStaff(staffMember);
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
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: ElevatedButton.icon(
            onPressed: () => editStaff(),
            icon: const Icon(Icons.person_add_alt),
            label: const Text('Add Employee'),
          ),
        ),
        const SizedBox(height: 12),
        for (final s in widget.repository.staff)
          Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: CircleAvatar(child: Text(s.name.substring(0, 1))),
              title: Text(
                s.name,
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
              subtitle: Text(
                '${s.position}\n${s.phone}\nSalary: \$${s.salary.toStringAsFixed(0)}',
              ),
              isThreeLine: true,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () => editStaff(member: s),
                    icon: const Icon(Icons.edit_outlined),
                  ),
                  IconButton(
                    onPressed: () => widget.repository.deleteStaff(s.id),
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
