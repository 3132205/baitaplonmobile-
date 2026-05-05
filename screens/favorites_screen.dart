import 'package:flutter/material.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFFBFBFB),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0.5,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text(
            "My Favorites",
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.search, color: Colors.black),
              onPressed: () {},
            ),
          ],
          bottom: const TabBar(
            indicatorColor: Color(0xFFF2426E),
            indicatorWeight: 3,
            labelColor: Color(0xFFF2426E),
            unselectedLabelColor: Colors.grey,
            labelStyle: TextStyle(fontWeight: FontWeight.bold),
            tabs: [
              Tab(text: "Salons"),
              Tab(text: "Stylists"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildSalonsList(),
            const Center(child: Text("Stylists List Coming Soon")),
          ],
        ),
      ),
    );
  }

  Widget _buildSalonsList() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildFavoriteCard(
          imageUrl: 'https://images.unsplash.com/photo-1560066984-138dadb4c035?w=800',
          status: "OPEN UNTIL 9:00 PM",
          name: "The Velvet Room",
          location: "0.8 miles away • Ha Dong",
          category: "Luxury Spa & Wellness",
          rating: "4.9",
        ),
        _buildFavoriteCard(
          imageUrl: 'https://images.unsplash.com/photo-1522337660859-02fbefca4702?w=800',
          status: "3.2 MILES AWAY",
          name: "Maison de Beauté",
          location: "5km, Thanh Xuan",
          category: "Premium Hair & Skin Care",
          rating: "4.8",
        ),
        _buildFavoriteCard(
          imageUrl: 'https://images.unsplash.com/photo-1600334089648-b0d9d3028eb2?w=800',
          status: "NEXT OPENING: TOMORROW 10AM",
          name: "Glow Studio",
          location: "7.5 km • Hoang Mai",
          category: "Holistic Facial Specialists",
          rating: "4.7",
        ),
      ],
    );
  }

  Widget _buildFavoriteCard({
    required String imageUrl,
    required String status,
    required String name,
    required String location,
    required String category,
    required String rating,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Phần ảnh đại diện
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
                child: Image.network(
                  imageUrl,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 15,
                right: 15,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.favorite, color: Color(0xFFF2426E), size: 20),
                ),
              ),
            ],
          ),
          // Phần thông tin chi tiết
          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      status,
                      style: const TextStyle(color: Color(0xFFF2426E), fontSize: 11, fontWeight: FontWeight.bold),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFDE8EE),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.star, color: Color(0xFFF2426E), size: 14),
                          const SizedBox(width: 4),
                          Text(rating, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  name,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    const Icon(Icons.location_on, color: Colors.grey, size: 14),
                    const SizedBox(width: 4),
                    Text(location, style: const TextStyle(color: Colors.grey, fontSize: 13)),
                  ],
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      category,
                      style: const TextStyle(color: Colors.grey, fontStyle: FontStyle.italic, fontSize: 13),
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF2426E),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                      ),
                      child: const Text("Book Now", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}