import 'package:flutter/material.dart';
import 'account_screen.dart';
import 'favorites_screen.dart';
import 'payment_methods_screen.dart';
import 'my_bookings_screen.dart'; // Đã đổi tên theo ý bạn

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFB),
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              children: [
                const SizedBox(height: 10),
                _buildItem(context, Icons.person_outline, "My Account", "Edit your profile details", const AccountScreen()),
                _buildItem(context, Icons.favorite_border, "My Favorites", "Your saved spas and salons", const FavoritesScreen()),
                _buildItem(context, Icons.payment_outlined, "Payment Methods", "Manage your cards and wallet", const PaymentMethodsScreen()),
                _buildItem(context, Icons.calendar_today_outlined, "My Bookings", "Track your appointments", const MyBookingsScreen()),
                const Divider(height: 40),
                _buildItem(context, Icons.logout, "Logout", "Sign out of your account", null, isLast: true),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 260,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [Color(0xFFF2426E), Color(0xFFFDA085)]),
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(40), bottomRight: Radius.circular(40)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          CircleAvatar(radius: 50, backgroundImage: NetworkImage('https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=500')),
          SizedBox(height: 10),
          Text("Hello, Beautiful", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
          Text("NguyenThiA.lumiere@gmail.com", style: TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }

  Widget _buildItem(BuildContext context, IconData icon, String title, String sub, Widget? screen, {bool isLast = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: Icon(icon, color: isLast ? Colors.red : Colors.black87),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: isLast ? Colors.red : Colors.black87)),
        subtitle: Text(sub, style: const TextStyle(fontSize: 11)),
        trailing: const Icon(Icons.chevron_right, size: 20),
        onTap: () {
          if (screen != null) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
          }
        },
      ),
    );
  }
}