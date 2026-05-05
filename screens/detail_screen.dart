import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/beauty_provider.dart';
import 'booking_form_screen.dart';

class DetailScreen extends StatelessWidget {
  final String spaId;
  const DetailScreen({super.key, required this.spaId});

  @override
  Widget build(BuildContext context) {
    const Color primaryPink = Color(0xFFF2426E);
    final spa = Provider.of<BeautyProvider>(context, listen: false).findById(spaId);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // 1. SliverAppBar với hiệu ứng Hero
              SliverAppBar(
                expandedHeight: 350,
                pinned: true,
                stretch: true,
                backgroundColor: Colors.white,
                elevation: 0,
                leading: Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: IconButton(
                    icon: const CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 18),
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                flexibleSpace: FlexibleSpaceBar(
                  stretchModes: const [StretchMode.zoomBackground],
                  background: Hero(
                    tag: 'spa-image-$spaId', // Phải khớp với tag ở trang danh sách
                    child: Image.network(
                      spa['image'],
                      fit: BoxFit.cover,
                      errorBuilder: (ctx, error, stack) => Container(
                        color: Colors.grey[200],
                        child: const Icon(Icons.image_not_supported, size: 50, color: Colors.grey),
                      ),
                    ),
                  ),
                ),
              ),
              
              // 2. Nội dung chi tiết
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Badge & Rating
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: primaryPink.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text("Premium Spa", 
                              style: TextStyle(color: primaryPink, fontSize: 12, fontWeight: FontWeight.bold)),
                          ),
                          Row(
                            children: [
                              const Icon(Icons.star_rounded, color: Colors.orange, size: 20),
                              Text(" ${spa['rating']}", style: const TextStyle(fontWeight: FontWeight.bold)),
                              Text(" (${spa['reviews']} reviews)", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                            ],
                          )
                        ],
                      ),
                      const SizedBox(height: 16),

                      Text(
                        spa['name'], 
                        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, letterSpacing: -0.8)
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.location_on_rounded, color: primaryPink, size: 18),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              spa['address'], 
                              style: TextStyle(color: Colors.grey[600], fontSize: 15, height: 1.4)
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),
                      const Text(
                        "About Us", 
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Trải nghiệm không gian thư giãn đẳng cấp tại ${spa['name']}. Chúng tôi cung cấp các liệu pháp chăm sóc sắc đẹp hiện đại, giúp bạn tái tạo năng lượng sau những giờ làm việc căng thẳng.",
                        style: TextStyle(color: Colors.grey[600], height: 1.6, fontSize: 15),
                      ),
                      
                      const SizedBox(height: 30),
                      const Text(
                        "Our Services", 
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)
                      ),
                      const SizedBox(height: 16),

                      _buildServiceItem("Full Body Massage", "\$80", "60 min", primaryPink),
                      _buildServiceItem("Facial Treatment", "\$50", "45 min", primaryPink),
                      _buildServiceItem("Deep Tissue Massage", "\$95", "75 min", primaryPink),
                      _buildServiceItem("Body Scrub", "\$45", "30 min", primaryPink),
                      
                      const SizedBox(height: 130), 
                    ],
                  ),
                ),
              )
            ],
          ),

          // 3. Nút Book Now (Cố định)
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 35),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05), 
                    blurRadius: 20, 
                    offset: const Offset(0, -5)
                  )
                ],
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryPink,
                  minimumSize: const Size(double.infinity, 60),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  elevation: 5,
                  shadowColor: primaryPink.withOpacity(0.3),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BookingFormScreen(spaData: spa),
                    ),
                  );
                },
                child: const Text(
                  "Đặt lịch ngay", 
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildServiceItem(String name, String price, String time, Color primaryColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBFB),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[100]!),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.spa_outlined, color: primaryColor, size: 24),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.access_time, size: 14, color: Colors.grey[400]),
                      const SizedBox(width: 4),
                      Text(time, style: TextStyle(color: Colors.grey[500], fontSize: 13)),
                    ],
                  ),
                ],
              ),
            ],
          ),
          Text(
            price, 
            style: TextStyle(color: primaryColor, fontWeight: FontWeight.bold, fontSize: 17)
          ),
        ],
      ),
    );
  }
}