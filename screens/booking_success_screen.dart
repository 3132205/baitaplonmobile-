import 'package:flutter/material.dart';

class BookingSuccessScreen extends StatelessWidget {
  final String date;
  final String time;

  const BookingSuccessScreen({super.key, required this.date, required this.time});

  @override
  Widget build(BuildContext context) {
    const Color primaryPink = Color(0xFFF2426E);

    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFB),
      appBar: AppBar(
        title: const Text("Chi tiết đặt lịch", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(25),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20)],
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    // QR Code giả lập từ API thực tế
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8F9FA),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Image.network(
                        'https://api.qrserver.com/v1/create-qr-code/?size=150x150&data=Lumiere-$time',
                        width: 140,
                        height: 140,
                      ),
                    ),
                    const SizedBox(height: 15),
                    const Text("Quét mã này tại quầy lễ tân", style: TextStyle(color: Colors.grey, fontSize: 13)),
                    const Padding(padding: EdgeInsets.symmetric(vertical: 20), child: Divider()),
                    
                    _infoRow("Cơ sở", "Lumière Wellness Spa"),
                    _infoRow("Dịch vụ", "Massage mô sâu"),
                    _infoRow("Ngày", date),
                    _infoRow("Giờ hẹn", time),
                    _infoRow("Trạng thái", "Đã xác nhận", valueColor: Colors.teal),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: ElevatedButton.icon(
              onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
              icon: const Icon(Icons.home, color: Colors.white),
              label: const Text("Về trang chủ", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryPink,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
          Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: valueColor ?? Colors.black)),
        ],
      ),
    );
  }
}