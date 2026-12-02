import 'package:flutter/material.dart';

import '../services/hotel_repository.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, required this.repository});
  final HotelRepository repository;

  @override
  Widget build(BuildContext context) {
    final available = repository.rooms
        .where((r) => r.status == 'Available')
        .length;
    final occupied = repository.rooms
        .where((r) => r.status == 'Occupied')
        .length;
    final reserved = repository.rooms
        .where((r) => r.status == 'Reserved')
        .length;
    final todayCheckIns = repository.bookings
        .where((b) => b.status == 'Confirmed')
        .length;
    final todayCheckOuts = repository.bookings
        .where((b) => b.status == 'Checked-in')
        .length;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF1769E0), Color(0xFF5595EA)],
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good morning, Admin',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Here is today’s hotel performance.',
                style: TextStyle(color: Color(0xFFEAF3FF)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: MediaQuery.sizeOf(context).width > 700 ? 4 : 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.25,
          children: [
            StatCard(
              title: 'Total Rooms',
              value: '${repository.rooms.length}',
              icon: Icons.bed_outlined,
              color: AppTheme.primary,
            ),
            StatCard(
              title: 'Available Rooms',
              value: '$available',
              icon: Icons.check_circle_outline,
              color: const Color(0xFF20A66A),
            ),
            StatCard(
              title: 'Occupied Rooms',
              value: '$occupied',
              icon: Icons.person_outline,
              color: const Color(0xFF7B61FF),
            ),
            StatCard(
              title: 'Reserved Rooms',
              value: '$reserved',
              icon: Icons.calendar_month_outlined,
              color: const Color(0xFFF29D38),
            ),
            StatCard(
              title: 'Total Guests',
              value: '${repository.guests.length}',
              icon: Icons.people_outline,
              color: const Color(0xFF16A1B9),
            ),
            StatCard(
              title: "Today's Check-ins",
              value: '$todayCheckIns',
              icon: Icons.login_outlined,
              color: const Color(0xFF20A66A),
            ),
            StatCard(
              title: "Today's Check-outs",
              value: '$todayCheckOuts',
              icon: Icons.logout_outlined,
              color: const Color(0xFFE05D68),
            ),
            StatCard(
              title: 'Total Revenue',
              value: '\$${repository.revenue.toStringAsFixed(0)}',
              icon: Icons.payments_outlined,
              color: const Color(0xFF1769E0),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Recent bookings',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.navy,
                ),
              ),
              const SizedBox(height: 12),
              if (repository.bookings.isEmpty)
                const Text('No bookings yet')
              else
                for (final b in repository.bookings.take(4))
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      backgroundColor: AppTheme.primary.withValues(alpha: .1),
                      child: const Icon(
                        Icons.person_outline,
                        color: AppTheme.primary,
                      ),
                    ),
                    title: Text(
                      b.guestName,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(
                      'Room ${b.roomNumber} • ${b.checkIn.day}/${b.checkIn.month}',
                    ),
                    trailing: StatusBadge(b.status),
                  ),
            ],
          ),
        ),
      ],
    );
  }
}
