# Grand Horizon Hotel Management System

A responsive Flutter hotel management app with dashboard, rooms, guests, bookings, payments, staff, reports, settings, and role-aware login.

## Run in VS Code

1. Install the Flutter SDK and configure Android or iOS tooling.
2. Open this folder in VS Code.
3. Run `flutter pub get`.
4. Select an emulator or connected device.
5. Press F5 or run `flutter run`.

## Demo accounts

- Admin: `admin@hotel.com` / `1234`
- Receptionist: `reception@hotel.com` / `1234`

## Database

The app uses an in-memory repository for demo and offline operation. `lib/database_schema.sql` contains the SQLite table schema and relationships. For production, connect `HotelRepository` to SQLite or Firebase and keep password hashes server-side.

## Structure

- `lib/models` - Domain models
- `lib/services` - Repository and application data
- `lib/screens` - Application screens
- `lib/widgets` - Reusable UI components
- `lib/theme` - Theme configuration
- `lib/database_schema.sql` - Database schema

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
