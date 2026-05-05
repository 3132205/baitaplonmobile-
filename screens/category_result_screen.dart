import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/beauty_provider.dart';
import 'detail_screen.dart';

class CategoryResultScreen extends StatelessWidget {
  final String categoryLabel;

  const CategoryResultScreen({super.key, required this.categoryLabel});

  @override
  Widget build(BuildContext context) {
    // Sử dụng listen: false để tránh rebuild không cần thiết
    final provider = Provider.of<BeautyProvider>(context, listen: false);

    final filteredList = provider.items.where((item) => 
      item['category'].toString().toLowerCase() == categoryLabel.toLowerCase()
    ).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFB),
      appBar: AppBar(
        title: Text(
          categoryLabel, 
          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18)
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: filteredList.isEmpty 
        ? _buildEmptyState() 
        : ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            itemCount: filteredList.length,
            // Thêm BouncingScrollPhysics để lướt mượt hơn trên iOS
            physics: const BouncingScrollPhysics(),
            itemBuilder: (ctx, i) => _buildResultCard(context, filteredList[i]),
          ),
    );
  }

  Widget _buildResultCard(BuildContext context, Map<String, dynamic> item) {
    const Color primaryPink = Color(0xFFF2426E);

    return GestureDetector(
      onTap: () => Navigator.push(
        context, 
        MaterialPageRoute(builder: (ctx) => DetailScreen(spaId: item['id']))
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04), 
              blurRadius: 20, 
              offset: const Offset(0, 8)
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Animation cho ảnh
            Hero(
              tag: 'spa-image-${item['id']}',
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                child: Image.network(
                  item['image'], 
                  height: 200, 
                  width: double.infinity, 
                  fit: BoxFit.cover,
                  // Placeholder khi đang load ảnh
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 200, 
                    color: Colors.grey[200], 
                    child: const Icon(Icons.broken_image, color: Colors.grey),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          item['name'], 
                          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        item['price'], 
                        style: const TextStyle(color: primaryPink, fontWeight: FontWeight.bold, fontSize: 16)
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded, color: Colors.orange, size: 18),
                      Text(
                        " ${item['rating']} ", 
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)
                      ),
                      Text(
                        "(${item['reviews']} đánh giá)", 
                        style: TextStyle(fontSize: 12, color: Colors.grey[600])
                      ),
                      const SizedBox(width: 12),
                      const Icon(Icons.location_on_rounded, color: Colors.grey, size: 16),
                      Expanded(
                        child: Text(
                          " ${item['address']}", 
                          style: TextStyle(color: Colors.grey[600], fontSize: 12), 
                          overflow: TextOverflow.ellipsis
                        ),
                      ),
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

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.grey[100], shape: BoxShape.circle),
            child: Icon(Icons.spa_outlined, size: 60, color: Colors.grey[300]),
          ),
          const SizedBox(height: 16),
          Text(
            "Chưa có cơ sở $categoryLabel nào", 
            style: const TextStyle(color: Colors.grey, fontSize: 16, fontWeight: FontWeight.w500)
          ),
          const SizedBox(height: 8),
          const Text("Chúng mình sẽ cập nhật sớm nhất!", style: TextStyle(color: Colors.grey, fontSize: 13)),
        ],
      ),
    );
  }
}