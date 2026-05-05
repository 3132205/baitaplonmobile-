import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/beauty_provider.dart';
import 'detail_screen.dart';
import 'category_result_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Sử dụng listen: true (mặc định) để màn hình cập nhật khi dữ liệu thay đổi
    final provider = Provider.of<BeautyProvider>(context);
    const Color primaryPink = Color(0xFFF2426E);

    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFB),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(), // Hiệu ứng cuộn mượt mà hơn
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 15),
              _buildHeader(),
              const SizedBox(height: 25),
              const Text(
                "Chào Minh Nguyen,", // Bạn có thể lấy tên từ User Provider nếu có
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, letterSpacing: -1),
              ),
              const Text(
                "Hôm nay bạn muốn làm đẹp gì?",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 25),
              _buildSearchBar(),
              const SizedBox(height: 25),
              _buildBanner(primaryPink),
              const SizedBox(height: 30),
              _buildSectionTitle(context, "Danh mục dịch vụ", primaryPink),
              const SizedBox(height: 15),
              _buildCategories(context, provider.categories, primaryPink),
              const SizedBox(height: 30),
              _buildSectionTitle(context, "Đề xuất gần bạn", primaryPink, hasFilter: true),
              const SizedBox(height: 15),
              
              // Kiểm tra nếu danh sách trống
              provider.items.isEmpty 
                ? _buildEmptyState()
                : ListView.builder(
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: provider.items.length,
                    itemBuilder: (ctx, i) => _buildSpaCard(context, provider.items[i], primaryPink),
                  ),
              const SizedBox(height: 40), // Thêm khoảng đệm dưới cùng
            ],
          ),
        ),
      ),
    );
  }

  // Header với hiệu ứng bo tròn và bóng đổ nhẹ cho avatar
  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const CircleAvatar(
              backgroundColor: Color(0xFFFDE8EE),
              radius: 18,
              child: Icon(Icons.location_on, color: Color(0xFFF2426E), size: 18),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("VỊ TRÍ HIỆN TẠI", style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.w900)),
                Text("Hà Nội, Việt Nam", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              ],
            ),
            const Icon(Icons.keyboard_arrow_down, size: 18),
          ],
        ),
        Stack(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
              ),
              child: const Icon(Icons.notifications_none_rounded, size: 26),
            ),
            Positioned(
              right: 2,
              top: 2,
              child: Container(
                width: 10, height: 10,
                decoration: BoxDecoration(color: const Color(0xFFF2426E), border: Border.all(color: Colors.white, width: 2), shape: BoxShape.circle),
              ),
            )
          ],
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 25, offset: const Offset(0, 10))],
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Tìm kiếm spa, dịch vụ làm đẹp...',
          prefixIcon: const Icon(Icons.search_rounded, color: Colors.black45),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(vertical: 18),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
        ),
      ),
    );
  }

  Widget _buildBanner(Color primaryColor) {
    return Container(
      height: 170,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        image: const DecorationImage(
          image: NetworkImage('https://images.unsplash.com/photo-1540555700478-4be289fbecef?w=600'),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          gradient: LinearGradient(
            colors: [Colors.black.withOpacity(0.8), Colors.transparent], 
            begin: Alignment.centerLeft
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Ưu đãi hè rực rỡ", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
            const Text("Giảm 20% các liệu trình chăm sóc da mặt", style: TextStyle(color: Colors.white70, fontSize: 13)),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor, 
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))
              ),
              child: const Text("Nhận ngay", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategories(BuildContext context, List<Map<String, dynamic>> cats, Color primaryColor) {
    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: cats.length,
        itemBuilder: (ctx, i) => Padding(
          padding: const EdgeInsets.only(right: 20),
          child: GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (ctx) => CategoryResultScreen(categoryLabel: cats[i]['label'])),
            ),
            child: Column(
              children: [
                Container(
                  width: 70, height: 70,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 15, offset: const Offset(0, 8))],
                  ),
                  child: Icon(cats[i]['icon'], color: primaryColor, size: 30),
                ),
                const SizedBox(height: 10),
                Text(cats[i]['label'], style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black87)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSpaCard(BuildContext context, Map<String, dynamic> item, Color primaryColor) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (ctx) => DetailScreen(spaId: item['id']))),
      child: Container(
        margin: const EdgeInsets.only(bottom: 25),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, 10))]
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Hero(
                  tag: 'spa-image-${item['id']}', // Tag phải trùng khớp với DetailScreen
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: Image.network(item['image'], height: 200, width: double.infinity, fit: BoxFit.cover),
                  ),
                ),
                Positioned(
                  top: 15, right: 15,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: Colors.white.withOpacity(0.9), borderRadius: BorderRadius.circular(15)),
                    child: Row(
                      children: [
                        const Icon(Icons.star_rounded, color: Colors.orange, size: 18),
                        Text(" ${item['rating'] ?? '4.8'}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                      ],
                    ),
                  ),
                )
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(item['name'], style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
                      Text(item['price'], style: TextStyle(color: primaryColor, fontWeight: FontWeight.w900, fontSize: 18)),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined, color: Colors.grey, size: 16),
                      const SizedBox(width: 4),
                      Text(item['address'], style: const TextStyle(color: Colors.grey, fontSize: 13)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title, Color primaryColor, {bool hasFilter = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: -0.5)),
        if (!hasFilter)
          GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (ctx) => const CategoryResultScreen(categoryLabel: "Tất cả"))),
            child: Text("Xem tất cả", style: TextStyle(color: primaryColor, fontWeight: FontWeight.bold, fontSize: 14)),
          ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 40),
        child: Text("Không có dữ liệu spa nào.", style: TextStyle(color: Colors.grey)),
      ),
    );
  }
}