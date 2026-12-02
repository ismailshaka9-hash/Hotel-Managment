import 'package:flutter/foundation.dart';

import '../models/models.dart';

class HotelRepository extends ChangeNotifier {
  final List<Room> rooms = [
    Room(
      id: 1,
      number: '101',
      type: 'Single',
      price: 8500,
      status: 'Available',
    ),
    Room(
      id: 2,
      number: '102',
      type: 'Double',
      price: 12500,
      status: 'Occupied',
    ),
    Room(
      id: 3,
      number: '201',
      type: 'Deluxe',
      price: 18000,
      status: 'Reserved',
    ),
    Room(
      id: 4,
      number: '301',
      type: 'Suite',
      price: 28000,
      status: 'Available',
    ),
    Room(
      id: 5,
      number: '202',
      type: 'Double',
      price: 12500,
      status: 'Maintenance',
    ),
  ];
  final List<Guest> guests = [
    Guest(
      id: 1,
      name: 'Aisha Bello',
      phone: '+234 801 234 5678',
      email: 'aisha@example.com',
      nationality: 'Nigerian',
      document: 'NG-A123456',
    ),
    Guest(
      id: 2,
      name: 'Daniel Mensah',
      phone: '+233 24 555 0182',
      email: 'daniel@example.com',
      nationality: 'Ghanaian',
      document: 'GH-445821',
    ),
  ];
  final List<Booking> bookings = [
    Booking(
      id: 1,
      guestName: 'Aisha Bello',
      roomNumber: '102',
      checkIn: DateTime.now(),
      checkOut: DateTime.now().add(const Duration(days: 3)),
      total: 37500,
      status: 'Checked-in',
    ),
    Booking(
      id: 2,
      guestName: 'Daniel Mensah',
      roomNumber: '201',
      checkIn: DateTime.now().add(const Duration(days: 1)),
      checkOut: DateTime.now().add(const Duration(days: 4)),
      total: 54000,
      status: 'Confirmed',
    ),
  ];
  final List<Payment> payments = [
    Payment(
      id: 1,
      guestName: 'Aisha Bello',
      amount: 37500,
      method: 'Card',
      status: 'Paid',
      date: DateTime.now(),
    ),
  ];
  final List<Staff> staff = [
    Staff(
      id: 1,
      name: 'Grace Okafor',
      phone: '+234 802 111 2233',
      position: 'Receptionist',
      salary: 180000,
    ),
    Staff(
      id: 2,
      name: 'Emeka Johnson',
      phone: '+234 809 444 7788',
      position: 'Manager',
      salary: 350000,
    ),
  ];

  int _nextRoom = 6;
  int _nextGuest = 3;
  int _nextBooking = 3;
  int _nextPayment = 2;
  int _nextStaff = 3;
  String role = 'Admin';

  bool login(String email, String password) {
    role = email.toLowerCase().contains('reception') ? 'Receptionist' : 'Admin';
    notifyListeners();
    return email.isNotEmpty && password.length >= 4;
  }

  void addRoom(Room room) {
    rooms.add(
      Room(
        id: _nextRoom++,
        number: room.number,
        type: room.type,
        price: room.price,
        status: room.status,
      ),
    );
    notifyListeners();
  }

  void updateRoom(Room room) {
    final i = rooms.indexWhere((x) => x.id == room.id);
    if (i >= 0) {
      rooms[i] = room;
      notifyListeners();
    }
  }

  void deleteRoom(int id) {
    rooms.removeWhere((x) => x.id == id);
    notifyListeners();
  }

  void addGuest(Guest guest) {
    guests.add(
      Guest(
        id: _nextGuest++,
        name: guest.name,
        phone: guest.phone,
        email: guest.email,
        nationality: guest.nationality,
        document: guest.document,
      ),
    );
    notifyListeners();
  }

  void updateGuest(Guest guest) {
    final i = guests.indexWhere((x) => x.id == guest.id);
    if (i >= 0) {
      guests[i] = guest;
      notifyListeners();
    }
  }

  void deleteGuest(int id) {
    guests.removeWhere((x) => x.id == id);
    notifyListeners();
  }

  void addBooking(Booking booking) {
    bookings.add(
      Booking(
        id: _nextBooking++,
        guestName: booking.guestName,
        roomNumber: booking.roomNumber,
        checkIn: booking.checkIn,
        checkOut: booking.checkOut,
        total: booking.total,
        status: booking.status,
      ),
    );
    final room = rooms.where((r) => r.number == booking.roomNumber);
    if (room.isNotEmpty)
      updateRoom(
        Room(
          id: room.first.id,
          number: room.first.number,
          type: room.first.type,
          price: room.first.price,
          status: 'Reserved',
        ),
      );
    notifyListeners();
  }

  void updateBooking(Booking booking) {
    final i = bookings.indexWhere((x) => x.id == booking.id);
    if (i >= 0) {
      bookings[i] = booking;
      notifyListeners();
    }
  }

  void cancelBooking(int id) {
    final i = bookings.indexWhere((x) => x.id == id);
    if (i >= 0) {
      updateBooking(
        Booking(
          id: bookings[i].id,
          guestName: bookings[i].guestName,
          roomNumber: bookings[i].roomNumber,
          checkIn: bookings[i].checkIn,
          checkOut: bookings[i].checkOut,
          total: bookings[i].total,
          status: 'Cancelled',
        ),
      );
    }
  }

  void checkIn(int id) {
    final i = bookings.indexWhere((x) => x.id == id);
    if (i >= 0) {
      updateBooking(
        Booking(
          id: bookings[i].id,
          guestName: bookings[i].guestName,
          roomNumber: bookings[i].roomNumber,
          checkIn: bookings[i].checkIn,
          checkOut: bookings[i].checkOut,
          total: bookings[i].total,
          status: 'Checked-in',
        ),
      );
      for (final r in rooms) {
        if (r.number == bookings[i].roomNumber)
          updateRoom(
            Room(
              id: r.id,
              number: r.number,
              type: r.type,
              price: r.price,
              status: 'Occupied',
            ),
          );
      }
    }
  }

  void checkOut(int id) {
    final i = bookings.indexWhere((x) => x.id == id);
    if (i >= 0) {
      updateBooking(
        Booking(
          id: bookings[i].id,
          guestName: bookings[i].guestName,
          roomNumber: bookings[i].roomNumber,
          checkIn: bookings[i].checkIn,
          checkOut: bookings[i].checkOut,
          total: bookings[i].total,
          status: 'Checked-out',
        ),
      );
      for (final r in rooms) {
        if (r.number == bookings[i].roomNumber)
          updateRoom(
            Room(
              id: r.id,
              number: r.number,
              type: r.type,
              price: r.price,
              status: 'Available',
            ),
          );
      }
      payments.add(
        Payment(
          id: _nextPayment++,
          guestName: bookings[i].guestName,
          amount: bookings[i].total,
          method: 'Card',
          status: 'Paid',
          date: DateTime.now(),
        ),
      );
      notifyListeners();
    }
  }

  void addPayment(Payment payment) {
    payments.add(
      Payment(
        id: _nextPayment++,
        guestName: payment.guestName,
        amount: payment.amount,
        method: payment.method,
        status: payment.status,
        date: payment.date,
      ),
    );
    notifyListeners();
  }

  void deletePayment(int id) {
    payments.removeWhere((x) => x.id == id);
    notifyListeners();
  }

  void addStaff(Staff staffMember) {
    staff.add(
      Staff(
        id: _nextStaff++,
        name: staffMember.name,
        phone: staffMember.phone,
        position: staffMember.position,
        salary: staffMember.salary,
      ),
    );
    notifyListeners();
  }

  void updateStaff(Staff staffMember) {
    final i = staff.indexWhere((x) => x.id == staffMember.id);
    if (i >= 0) {
      staff[i] = staffMember;
      notifyListeners();
    }
  }

  void deleteStaff(int id) {
    staff.removeWhere((x) => x.id == id);
    notifyListeners();
  }

  double get revenue => payments
      .where((p) => p.status == 'Paid')
      .fold(0, (sum, p) => sum + p.amount);
}
