import 'package:flutter/material.dart';

import 'screens/login_screen.dart';
import 'services/hotel_repository.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const HotelApp());
}

class HotelApp extends StatefulWidget {
  const HotelApp({super.key});

  @override
  State<HotelApp> createState() => _HotelAppState();
}

class _HotelAppState extends State<HotelApp> {
  final HotelRepository repository = HotelRepository();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'City View Hotel',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: LoginScreen(repository: repository),
    );
  }
}
