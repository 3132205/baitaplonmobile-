import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent, 
        elevation: 0, 
        centerTitle: true,
        title: const Text("REGISTRATION", style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Center(child: Container(padding: const EdgeInsets.all(15), decoration: const BoxDecoration(color: Color(0xFFFDE8EE), shape: BoxShape.circle), child: const Icon(Icons.spa, color: Color(0xFFF2426E), size: 30))),
            const SizedBox(height: 20),
            const Text("Create Beauty Account", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Text("Join our community of wellness and luxury.", style: TextStyle(color: Colors.grey, fontSize: 14)),
            const SizedBox(height: 30),

            _buildField("Full Name", "Enter your full name", Icons.person_outline),
            _buildField("Email Address", "name@example.com", Icons.email_outlined),
            _buildField("Phone Number", "+1 (555) 000-0000", Icons.phone_outlined),
            _buildField("Password", "Create a password", Icons.lock_outline, isPass: true),

            const SizedBox(height: 10),
            Row(
              children: [
                Checkbox(value: false, onChanged: (v) {}, shape: const CircleBorder(), activeColor: const Color(0xFFF2426E)),
                const Expanded(child: Text("I agree to the Terms of Service and Privacy Policy.", style: TextStyle(fontSize: 11))),
              ],
            ),
            const SizedBox(height: 25),

            // Nút Create Account
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context), // Quay lại Login sau khi đăng ký ảo
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFF2426E), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                child: const Text("Create Account", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            
            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Already have an account? "),
                GestureDetector(onTap: () => Navigator.pop(context), child: const Text("Sign In", style: TextStyle(color: Color(0xFFF2426E), fontWeight: FontWeight.bold))),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField(String label, String hint, IconData icon, {bool isPass = false}) => Padding(
    padding: const EdgeInsets.only(bottom: 15),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        TextField(
          obscureText: isPass,
          decoration: InputDecoration(
            prefixIcon: Icon(icon, size: 20, color: Colors.blueGrey),
            hintText: hint,
            suffixIcon: isPass ? const Icon(Icons.visibility_outlined, size: 20) : null,
            filled: true,
            fillColor: const Color(0xFFF8F9FA),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
          ),
        ),
      ],
    ),
  );
}