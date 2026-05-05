import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart'; 
import '../providers/booking_provider.dart';

class BookingFormScreen extends StatefulWidget {
  final Map<String, dynamic> spaData;
  const BookingFormScreen({super.key, required this.spaData});

  @override
  State<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends State<BookingFormScreen> {
  String selectedTime = "11:15 SA"; // Mặc định sáng
  int selectedDateIndex = 0; 

  // Việt hóa danh sách khung giờ
  final List<String> morningSlots = ["09:00 SA", "10:30 SA", "11:15 SA"];
  final List<String> afternoonSlots = ["01:00 CH", "02:45 CH", "03:30 CH"];

  @override
  Widget build(BuildContext context) {
    final String name = widget.spaData['name'] ?? "Trung tâm Spa";
    final String image = widget.spaData['image'] ?? "https://via.placeholder.com/150";
    final String price = widget.spaData['price']?.toString() ?? "0";

    return Scaffold(
      backgroundColor: const Color(0xFFFDFDFD),
      appBar: AppBar(
        title: const Text("Đặt lịch hẹn", style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Thanh tiến trình (Progress Bar)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text("BƯỚC 2/3", style: TextStyle(color: Color(0xFFF2426E), fontWeight: FontWeight.bold, fontSize: 12)),
                      Text("Hoàn thành 66%", style: TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: 0.66,
                    backgroundColor: Colors.pink[50],
                    valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFF2426E)),
                  ),
                  const SizedBox(height: 25),

                  // 2. Thẻ dịch vụ đã chọn
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.network(image, width: 70, height: 70, fit: BoxFit.cover),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                              const Text("Dịch vụ chuyên nghiệp", style: TextStyle(color: Colors.grey, fontSize: 12)),
                              const SizedBox(height: 5),
                              Text("$price VNĐ • 45 phút", style: const TextStyle(color: Color(0xFFF2426E), fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                        TextButton(onPressed: () => Navigator.pop(context), child: const Text("Đổi", style: TextStyle(color: Color(0xFFF2426E)))),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),
                  const Text("Chọn ngày", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                  
                  // 3. Chọn ngày hàng ngang (Việt hóa Thứ/Ngày)
                  const SizedBox(height: 15),
                  SizedBox(
                    height: 90,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 14, // Cho phép đặt lịch trong 2 tuần
                      itemBuilder: (context, index) {
                        DateTime date = DateTime.now().add(Duration(days: index));
                        bool isSelected = selectedDateIndex == index;
                        // Chuyển sang định dạng tiếng Việt
                        String weekday = index == 0 ? "H.nay" : DateFormat('EE', 'vi').format(date);
                        
                        return GestureDetector(
                          onTap: () => setState(() => selectedDateIndex = index),
                          child: Container(
                            width: 70,
                            margin: const EdgeInsets.only(right: 12),
                            decoration: BoxDecoration(
                              color: isSelected ? const Color(0xFFF2426E) : Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(color: isSelected ? Colors.transparent : Colors.grey[200]!),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(weekday.toUpperCase(), style: TextStyle(color: isSelected ? Colors.white70 : Colors.grey, fontSize: 11)),
                                const SizedBox(height: 5),
                                Text(DateFormat('dd').format(date), style: TextStyle(color: isSelected ? Colors.white : Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 30),
                  const Text("Khung giờ trống", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                  
                  // 4. Khung giờ sáng/chiều
                  _buildTimeSection("BUỔI SÁNG", morningSlots, Icons.wb_twilight_rounded),
                  _buildTimeSection("BUỔI CHIỀU", afternoonSlots, Icons.wb_sunny_rounded),
                ],
              ),
            ),
          ),

          // 5. Nút xác nhận cuối trang
          Container(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Tổng chi phí", style: TextStyle(color: Colors.grey)),
                    Text("$price VNĐ", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF2426E),
                    minimumSize: const Size(double.infinity, 55),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    elevation: 0,
                  ),
                  icon: const Icon(Icons.check_circle_outline, size: 20, color: Colors.white),
                  label: const Text("Xác nhận đặt lịch", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                  onPressed: () {
                    // Logic xác nhận
                    final selectedFullDate = DateFormat('dd/MM/yyyy').format(DateTime.now().add(Duration(days: selectedDateIndex)));
                    
                    context.read<BookingProvider>().addBooking({
                      'name': name,
                      'image': image,
                      'date': selectedFullDate,
                      'time': selectedTime,
                    });

                    // Hiển thị thông báo hoặc chuyển sang trang Success
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Đã đặt lịch tại $name lúc $selectedTime $selectedFullDate")),
                    );
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeSection(String title, List<String> slots, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Row(
          children: [
            Icon(icon, size: 16, color: Colors.grey[400]),
            const SizedBox(width: 8),
            Text(title, style: TextStyle(color: Colors.grey[600], fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: slots.map((time) {
            bool isSelected = selectedTime == time;
            return GestureDetector(
              onTap: () => setState(() => selectedTime = time),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFFF2426E) : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: isSelected ? Colors.transparent : Colors.grey[200]!),
                ),
                child: Text(
                  time, 
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black87, 
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500
                  )
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}