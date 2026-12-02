import 'package:flutter/material.dart';

import '../services/hotel_repository.dart';
import '../theme/app_theme.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key, required this.repository});
  final HotelRepository repository;

  @override
  Widget build(BuildContext context) {
    final occupied = repository.rooms
        .where((room) => room.status == 'Occupied')
        .length;
    final occupancy = repository.rooms.isEmpty
        ? 0
        : (occupied / repository.rooms.length * 100).round();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Revenue overview',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: AppTheme.navy,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          height: 180,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '\$${repository.revenue.toStringAsFixed(0)}',
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: AppTheme.primary,
                ),
              ),
              const Text('Total collected'),
              const SizedBox(height: 20),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (final height in [0.45, 0.7, 0.55, 0.85, 0.65, 0.95])
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 5),
                          height: 100 * height,
                          decoration: BoxDecoration(
                            color: AppTheme.primary.withValues(alpha: height),
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _reportCard(
              'Daily Revenue',
              '\$${repository.revenue.toStringAsFixed(0)}',
              Icons.today_outlined,
            ),
            _reportCard(
              'Weekly Revenue',
              '\$${(repository.revenue * 6).toStringAsFixed(0)}',
              Icons.date_range_outlined,
            ),
            _reportCard(
              'Monthly Revenue',
              '\$${(repository.revenue * 24).toStringAsFixed(0)}',
              Icons.calendar_month_outlined,
            ),
            _reportCard('Occupancy', '$occupancy%', Icons.bed_outlined),
            _reportCard(
              'Bookings',
              '${repository.bookings.length}',
              Icons.assignment_outlined,
            ),
            _reportCard(
              'Payments',
              '${repository.payments.length}',
              Icons.receipt_long_outlined,
            ),
          ],
        ),
      ],
    );
  }

  Widget _reportCard(String title, String value, IconData icon) {
    return SizedBox(
      width: 170,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: AppTheme.primary),
              const SizedBox(height: 10),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(title, style: const TextStyle(color: Color(0xFF7B8A9A))),
            ],
          ),
        ),
      ),
    );
  }
}
