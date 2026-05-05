import 'package:flutter/material.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryPink = Color(0xFFF2426E);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false, // Để title lệch trái theo phong cách hiện đại
        title: const Text(
          "LUMIÈRE",
          style: TextStyle(
            color: Colors.black, 
            fontWeight: FontWeight.w900, 
            letterSpacing: 4, // Tăng khoảng cách chữ cho sang trọng
            fontSize: 22
          ),
        ),
        actions: [
          Stack( // Thêm chấm đỏ thông báo cho sinh động
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_none_rounded, color: Colors.black, size: 28),
                onPressed: () {},
              ),
              Positioned(
                right: 12,
                top: 12,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(color: primaryPink, shape: BoxShape.circle),
                ),
              )
            ],
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Search Bar
            _buildSearchBar(),

            // 2. Discover Nearby
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 25, 20, 15),
              child: Text("Khám phá xung quanh", 
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: -0.5)),
            ),
            _buildMapPreview(primaryPink),

            // 3. Editor's Choice
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 35, 20, 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Editor's Choice", 
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
                  TextButton(
                    onPressed: () {},
                    child: const Text("Xem tất cả", style: TextStyle(color: primaryPink, fontWeight: FontWeight.bold)),
                  )
                ],
              ),
            ),
            
            _buildEditorGrid(primaryPink),
            
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Container(
        height: 55,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F7),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const TextField(
          decoration: InputDecoration(
            icon: Icon(Icons.search_rounded, color: Colors.black54),
            hintText: "Tìm kiếm salon, spa, hoặc phong cách...",
            border: InputBorder.none,
            hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
          ),
        ),
      ),
    );
  }

  Widget _buildMapPreview(Color primaryColor) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      height: 160,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10))
        ],
        image: const DecorationImage(
          image: NetworkImage("https://images.unsplash.com/photo-1526778548025-fa2f459cd5c1?w=800"),
          fit: BoxFit.cover,
        ),
      ),
      child: Center(
        child: ClipRRect( // Làm hiệu ứng kính mờ (Glassmorphism) cho tag
          borderRadius: BorderRadius.circular(30),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            color: Colors.white.withOpacity(0.9),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.location_on_rounded, color: primaryColor, size: 18),
                const SizedBox(width: 8),
                const Text("12 địa điểm đang hoạt động", 
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.black87)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEditorGrid(Color primaryPink) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: _buildFeaturedCard(
              "Quy trình Glass Skin 2026", 
              "https://images.unsplash.com/photo-1512496015851-a90fb38ba796?w=800", 
              300,
              primaryPink,
              isTrend: true
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              children: [
                _buildFeaturedCard(
                  "Trang điểm tối giản", 
                  "https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9?w=500", 
                  140,
                  primaryPink
                ),
                const SizedBox(height: 15),
                _buildFeaturedCard(
                  "Bộ sưu tập Bridal", 
                  "https://images.unsplash.com/photo-1506126613408-eca07ce68773?w=800", 
                  145,
                  primaryPink
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedCard(String title, String imageUrl, double height, Color primaryColor, {bool isTrend = false}) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        image: DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [Colors.black.withOpacity(0.85), Colors.transparent],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isTrend)
              Container(
                margin: const EdgeInsets.only(bottom: 6),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: primaryColor, borderRadius: BorderRadius.circular(8)),
                child: const Text("XU HƯỚNG", style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
              ),
            Text(title, 
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16, height: 1.2)),
          ],
        ),
      ),
    );
  }
}