import 'package:flutter/material.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  // 1. Tạo các Controller để quản lý nội dung nhập vào
  final TextEditingController _nameController = TextEditingController(text: "Nguyễn Thị A");
  final TextEditingController _emailController = TextEditingController(text: "Nguyễn Thị A.lumiere@gmail.com");
  final TextEditingController _phoneController = TextEditingController(text: "+84 987 654 321");
  final TextEditingController _dobController = TextEditingController(text: "15/05/1995");

  // 2. Hàm chọn ngày sinh thực tế
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(1995, 5, 15),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: Color(0xFFF2426E)),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _dobController.text = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Chỉnh sửa hồ sơ",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 35),
            // Sử dụng các ô nhập liệu thực tế
            _buildAccountInputField(Icons.person_outline, "Họ và tên", _nameController),
            _buildAccountInputField(Icons.email_outlined, "Địa chỉ Email", _emailController),
            _buildAccountInputField(Icons.phone_android_outlined, "Số điện thoại", _phoneController),
            
            // Ô Ngày sinh có thể nhấn để chọn lịch
            GestureDetector(
              onTap: () => _selectDate(context),
              child: AbsorbPointer(
                child: _buildAccountInputField(Icons.calendar_today_outlined, "Ngày sinh", _dobController, showCalendar: true),
              ),
            ),

            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(" TÀI KHOẢN & BẢO MẬT", style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 15),
            _buildMenuOption(Icons.lock_outline, "Đổi mật khẩu"),
            _buildMenuOption(Icons.notifications_none_outlined, "Cài đặt thông báo"),
            const SizedBox(height: 30),
            _buildSaveButton(),
          ],
        ),
      ),
    );
  }

  // Widget Header giữ nguyên thiết kế đẹp của bạn
  Widget _buildProfileHeader() {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: const Color(0xFFF2426E).withOpacity(0.1), width: 2)),
              child: const CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage('https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=500'),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(color: Color(0xFFF2426E), shape: BoxShape.circle),
              child: const Icon(Icons.camera_alt, color: Colors.white, size: 18),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Text("Thay đổi ảnh đại diện", style: TextStyle(color: Color(0xFFF2426E), fontWeight: FontWeight.w600)),
      ],
    );
  }

  // Nâng cấp: Chuyển sang TextFormField để nhập liệu được
  Widget _buildAccountInputField(IconData icon, String label, TextEditingController controller, {bool showCalendar = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: TextFormField(
        controller: controller,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        decoration: InputDecoration(
          icon: Icon(icon, color: Colors.grey, size: 22),
          labelText: label,
          labelStyle: const TextStyle(color: Colors.grey, fontSize: 12),
          border: InputBorder.none,
          suffixIcon: showCalendar ? const Icon(Icons.calendar_today, color: Colors.black87, size: 18) : null,
        ),
      ),
    );
  }

  Widget _buildMenuOption(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey, size: 22),
          const SizedBox(width: 15),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
          const Spacer(),
          const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 14),
        ],
      ),
    );
  }

  Widget _buildSaveButton() {
    return InkWell(
      onTap: () {
        // Hiển thị thông báo khi lưu thành công
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Đã lưu thay đổi thành công!"),
            backgroundColor: Color(0xFFF2426E),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        height: 55,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: const Color(0xFFF2426E),
          boxShadow: [BoxShadow(color: const Color(0xFFF2426E).withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))],
        ),
        child: const Center(
          child: Text("Lưu thay đổi", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        ),
      ),
    );
  }
}