import 'package:flutter/material.dart';

import '../models/models.dart';
import '../services/hotel_repository.dart';
import '../widgets/common_widgets.dart';

class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key, required this.repository});
  final HotelRepository repository;
  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> {
  String query = '';
  Future<void> createBooking() async {
    if (widget.repository.guests.isEmpty) return;
    String guest = widget.repository.guests.first.name;
    final available = widget.repository.rooms
        .where((r) => r.status == 'Available')
        .toList();
    if (available.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('No available rooms')));
      return;
    }
    String room = available.first.number;
    DateTime checkIn = DateTime.now();
    DateTime checkOut = DateTime.now().add(const Duration(days: 1));
    String status = 'Confirmed';
    final form = GlobalKey<FormState>();
    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialog) {
          final r = available.firstWhere((x) => x.number == room);
          final nights = checkOut.difference(checkIn).inDays.clamp(1, 365);
          final total = r.price * nights;
          return AlertDialog(
            title: const Text('New Reservation'),
            content: Form(
              key: form,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DropdownButtonFormField(
                      value: guest,
                      items: widget.repository.guests
                          .map(
                            (g) => DropdownMenuItem(
                              value: g.name,
                              child: Text(g.name),
                            ),
                          )
                          .toList(),
                      onChanged: (v) => setDialog(() => guest = v!),
                      decoration: const InputDecoration(labelText: 'Guest'),
                    ),
                    const SizedBox(height: 10),
                    DropdownButtonFormField(
                      value: room,
                      items: available
                          .map(
                            (r) => DropdownMenuItem(
                              value: r.number,
                              child: Text('Room ${r.number} - ${r.type}'),
                            ),
                          )
                          .toList(),
                      onChanged: (v) => setDialog(() => room = v!),
                      decoration: const InputDecoration(
                        labelText: 'Available room',
                      ),
                    ),
                    const SizedBox(height: 10),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Check-in'),
                      subtitle: Text(
                        '${checkIn.day}/${checkIn.month}/${checkIn.year}',
                      ),
                      trailing: const Icon(Icons.calendar_today),
                      onTap: () async {
                        final d = await showDatePicker(
                          context: ctx,
                          firstDate: DateTime.now().subtract(
                            const Duration(days: 1),
                          ),
                          lastDate: DateTime.now().add(
                            const Duration(days: 365),
                          ),
                          initialDate: checkIn,
                        );
                        if (d != null) setDialog(() => checkIn = d);
                      },
                    ),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Check-out'),
                      subtitle: Text(
                        '${checkOut.day}/${checkOut.month}/${checkOut.year}',
                      ),
                      trailing: const Icon(Icons.calendar_today),
                      onTap: () async {
                        final d = await showDatePicker(
                          context: ctx,
                          firstDate: checkIn.add(const Duration(days: 1)),
                          lastDate: DateTime.now().add(
                            const Duration(days: 365),
                          ),
                          initialDate: checkOut,
                        );
                        if (d != null) setDialog(() => checkOut = d);
                      },
                    ),
                    DropdownButtonFormField(
                      value: status,
                      items:
                          const [
                                'Pending',
                                'Confirmed',
                                'Checked-in',
                                'Checked-out',
                                'Cancelled',
                              ]
                              .map(
                                (v) =>
                                    DropdownMenuItem(value: v, child: Text(v)),
                              )
                              .toList(),
                      onChanged: (v) => setDialog(() => status = v!),
                      decoration: const InputDecoration(labelText: 'Status'),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Estimated total: \$${total.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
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
                  if (checkOut.isAfter(checkIn)) {
                    widget.repository.addBooking(
                      Booking(
                        id: 0,
                        guestName: guest,
                        roomNumber: room,
                        checkIn: checkIn,
                        checkOut: checkOut,
                        total: total.toDouble(),
                        status: status,
                      ),
                    );
                    Navigator.pop(ctx);
                  }
                },
                child: const Text('Create'),
              ),
            ],
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final list = widget.repository.bookings
        .where(
          (b) =>
              b.guestName.toLowerCase().contains(query) ||
              b.roomNumber.contains(query),
        )
        .toList();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(
              child: SearchField(
                hint: 'Search bookings',
                onChanged: (v) => setState(() => query = v.toLowerCase()),
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton.icon(
              onPressed: createBooking,
              icon: const Icon(Icons.add),
              label: const Text('New'),
            ),
          ],
        ),
        const SizedBox(height: 14),
        for (final b in list)
          Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          b.guestName,
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      StatusBadge(b.status),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Room ${b.roomNumber} • ${b.checkIn.day}/${b.checkIn.month} to ${b.checkOut.day}/${b.checkOut.month}',
                  ),
                  Text(
                    'Total: \$${b.total.toStringAsFixed(0)}',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    children: [
                      if (b.status != 'Checked-in' &&
                          b.status != 'Checked-out' &&
                          b.status != 'Cancelled')
                        OutlinedButton(
                          onPressed: () => widget.repository.checkIn(b.id),
                          child: const Text('Check-in'),
                        ),
                      if (b.status == 'Checked-in')
                        ElevatedButton(
                          onPressed: () => widget.repository.checkOut(b.id),
                          child: const Text('Check-out'),
                        ),
                      if (b.status != 'Cancelled' && b.status != 'Checked-out')
                        TextButton(
                          onPressed: () =>
                              widget.repository.cancelBooking(b.id),
                          child: const Text('Cancel'),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
