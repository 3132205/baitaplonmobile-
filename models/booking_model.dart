import 'package:flutter/material.dart';

// Định nghĩa các trạng thái của lịch hẹn
enum BookingStatus { confirmed, pending, cancelled, completed }

class BookingModel {
  final String id;
  final String salonName;    // Tên Spa/Salon (vd: Lumière Wellness Spa)
  final String serviceName;  // Tên dịch vụ (vd: Deep Tissue Massage)
  final String dateTime;     // Thời gian (vd: TUESDAY, OCT 13 • 11:15 AM)
  final String imageUrl;     // Ảnh minh họa của Salon
  final BookingStatus status; // Trạng thái đơn hàng

  BookingModel({
    required this.id,
    required this.salonName,
    required this.serviceName,
    required this.dateTime,
    required this.imageUrl,
    this.status = BookingStatus.confirmed, // Mặc định là Confirmed
  });

  // Hàm tiện ích để lấy màu sắc theo trạng thái
  Color get statusColor {
    switch (status) {
      case BookingStatus.confirmed:
        return const Color(0xFFD1FAE5); // Xanh lá nhạt
      case BookingStatus.pending:
        return Colors.orange.shade100;
      case BookingStatus.cancelled:
        return Colors.red.shade100;
      default:
        return Colors.grey.shade200;
    }
  }

  // Hàm tiện ích để lấy màu chữ theo trạng thái
  Color get statusTextColor {
    switch (status) {
      case BookingStatus.confirmed:
        return const Color(0xFF059669); // Xanh lá đậm
      case BookingStatus.pending:
        return Colors.orange.shade900;
      default:
        return Colors.black54;
    }
  }
}