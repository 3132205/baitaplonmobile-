import 'package:flutter/material.dart';

class BookingProvider with ChangeNotifier {
  final List<Map<String, dynamic>> _myBookings = [];

  List<Map<String, dynamic>> get myBookings => _myBookings;

  void addBooking(Map<String, dynamic> booking) {
    _myBookings.add(booking);
    notifyListeners();
  }
}