import 'package:flutter/material.dart';

import '../models/models.dart';
import '../services/hotel_repository.dart';
import '../widgets/common_widgets.dart';

class PaymentsScreen extends StatefulWidget {
  const PaymentsScreen({super.key, required this.repository});
  final HotelRepository repository;
  @override
  State<PaymentsScreen> createState() => _PaymentsScreenState();
}

class _PaymentsScreenState extends State<PaymentsScreen> {
  String query = '';
  Future<void> recordPayment() async {
    if (widget.repository.guests.isEmpty) return;
    String guest = widget.repository.guests.first.name;
    String method = 'Cash';
    String status = 'Paid';
    final amount = TextEditingController();
    final form = GlobalKey<FormState>();

    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Record Payment'),
        content: Form(
          key: form,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: guest,
                items: widget.repository.guests
                    .map(
                      (g) =>
                          DropdownMenuItem(value: g.name, child: Text(g.name)),
                    )
                    .toList(),
                onChanged: (value) => guest = value!,
                decoration: const InputDecoration(labelText: 'Guest'),
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: amount,
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value == null || double.tryParse(value) == null
                    ? 'Enter amount'
                    : null,
                decoration: const InputDecoration(labelText: 'Amount'),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: method,
                items: const ['Cash', 'Card', 'Mobile Money']
                    .map(
                      (value) =>
                          DropdownMenuItem(value: value, child: Text(value)),
                    )
                    .toList(),
                onChanged: (value) => method = value!,
                decoration: const InputDecoration(labelText: 'Payment method'),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: status,
                items: const ['Paid', 'Pending', 'Partially Paid']
                    .map(
                      (value) =>
                          DropdownMenuItem(value: value, child: Text(value)),
                    )
                    .toList(),
                onChanged: (value) => status = value!,
                decoration: const InputDecoration(labelText: 'Status'),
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
                widget.repository.addPayment(
                  Payment(
                    id: 0,
                    guestName: guest,
                    amount: double.parse(amount.text),
                    method: method,
                    status: status,
                    date: DateTime.now(),
                  ),
                );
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
    final list = widget.repository.payments
        .where((p) => p.guestName.toLowerCase().contains(query))
        .toList();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(
              child: SearchField(
                hint: 'Search payments',
                onChanged: (v) => setState(() => query = v.toLowerCase()),
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton.icon(
              onPressed: recordPayment,
              icon: const Icon(Icons.add),
              label: const Text('Payment'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total collected',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                Text(
                  '\$${widget.repository.revenue.toStringAsFixed(0)}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        for (final p in list)
          Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.payments_outlined)),
              title: Text(
                p.guestName,
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
              subtitle: Text(
                '${p.method} • ${p.date.day}/${p.date.month}/${p.date.year}',
              ),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '\$${p.amount.toStringAsFixed(0)}',
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  StatusBadge(p.status),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
