class Room {
  Room({
    required this.id,
    required this.number,
    required this.type,
    required this.price,
    required this.status,
  });
  final int id;
  final String number;
  final String type;
  final double price;
  final String status;
}

class Guest {
  Guest({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.nationality,
    required this.document,
  });
  final int id;
  final String name;
  final String phone;
  final String email;
  final String nationality;
  final String document;
}

class Booking {
  Booking({
    required this.id,
    required this.guestName,
    required this.roomNumber,
    required this.checkIn,
    required this.checkOut,
    required this.total,
    required this.status,
  });
  final int id;
  final String guestName;
  final String roomNumber;
  final DateTime checkIn;
  final DateTime checkOut;
  final double total;
  final String status;
}

class Payment {
  Payment({
    required this.id,
    required this.guestName,
    required this.amount,
    required this.method,
    required this.status,
    required this.date,
  });
  final int id;
  final String guestName;
  final double amount;
  final String method;
  final String status;
  final DateTime date;
}

class Staff {
  Staff({
    required this.id,
    required this.name,
    required this.phone,
    required this.position,
    required this.salary,
  });
  final int id;
  final String name;
  final String phone;
  final String position;
  final double salary;
}
