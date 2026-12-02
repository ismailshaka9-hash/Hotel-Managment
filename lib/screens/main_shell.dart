import 'package:flutter/material.dart';

import '../services/hotel_repository.dart';
import '../theme/app_theme.dart';
import 'dashboard_screen.dart';
import 'rooms_screen.dart';
import 'guests_screen.dart';
import 'bookings_screen.dart';
import 'payments_screen.dart';
import 'staff_screen.dart';
import 'reports_screen.dart';
import 'settings_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key, required this.repository});
  final HotelRepository repository;
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;
  late final List<Widget> screens;

  @override
  void initState() {
    super.initState();
    screens = [
      DashboardScreen(repository: widget.repository),
      RoomsScreen(repository: widget.repository),
      GuestsScreen(repository: widget.repository),
      BookingsScreen(repository: widget.repository),
      PaymentsScreen(repository: widget.repository),
      StaffScreen(repository: widget.repository),
      ReportsScreen(repository: widget.repository),
      SettingsScreen(repository: widget.repository),
    ];
  }

  static const titles = [
    'Dashboard',
    'Rooms',
    'Guests',
    'Bookings',
    'Payments',
    'Staff',
    'Reports',
    'Settings',
  ];
  static const icons = [
    Icons.dashboard_outlined,
    Icons.bed_outlined,
    Icons.people_outline,
    Icons.calendar_month_outlined,
    Icons.payments_outlined,
    Icons.badge_outlined,
    Icons.bar_chart_outlined,
    Icons.settings_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final body = AnimatedBuilder(
      animation: widget.repository,
      builder: (_, __) => screens[index],
    );
    return Scaffold(
      appBar: AppBar(
        title: Text(
          titles[index],
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            color: AppTheme.navy,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 17,
                  backgroundColor: AppTheme.primary,
                  child: Text('A', style: TextStyle(color: Colors.white)),
                ),
                const SizedBox(width: 8),
                if (!wide)
                  const SizedBox.shrink()
                else
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Hotel Admin',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.navy,
                        ),
                      ),
                      Text(
                        widget.repository.role,
                        style: const TextStyle(
                          fontSize: 10,
                          color: Color(0xFF8795A1),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
      body: wide
          ? Row(
              children: [
                NavigationRail(
                  selectedIndex: index,
                  onDestinationSelected: (v) => setState(() => index = v),
                  backgroundColor: Colors.white,
                  extended: MediaQuery.sizeOf(context).width >= 1200,
                  leading: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 18),
                    child: Icon(
                      Icons.apartment_rounded,
                      color: AppTheme.primary,
                      size: 34,
                    ),
                  ),
                  destinations: [
                    for (int i = 0; i < titles.length; i++)
                      NavigationRailDestination(
                        icon: Icon(icons[i]),
                        label: Text(titles[i]),
                      ),
                  ],
                ),
                Expanded(child: body),
              ],
            )
          : body,
      bottomNavigationBar: wide
          ? null
          : NavigationBar(
              selectedIndex: index,
              onDestinationSelected: (v) => setState(() => index = v),
              labelBehavior:
                  NavigationDestinationLabelBehavior.onlyShowSelected,
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.dashboard_outlined),
                  label: 'Dashboard',
                ),
                NavigationDestination(
                  icon: Icon(Icons.bed_outlined),
                  label: 'Rooms',
                ),
                NavigationDestination(
                  icon: Icon(Icons.people_outline),
                  label: 'Guests',
                ),
                NavigationDestination(
                  icon: Icon(Icons.calendar_month_outlined),
                  label: 'Bookings',
                ),
                NavigationDestination(
                  icon: Icon(Icons.payments_outlined),
                  label: 'Payments',
                ),
                NavigationDestination(
                  icon: Icon(Icons.badge_outlined),
                  label: 'Staff',
                ),
                NavigationDestination(
                  icon: Icon(Icons.bar_chart_outlined),
                  label: 'Reports',
                ),
                NavigationDestination(
                  icon: Icon(Icons.settings_outlined),
                  label: 'Settings',
                ),
              ],
            ),
      drawer: !wide ? null : null,
    );
  }
}
