import 'package:flutter/material.dart';

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  String selectedMethod = 'Apple Pay'; // Giá trị mặc định

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFB),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "LUMIÈRE Checkout",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                const Text(
                  "Payment Methods",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF1A1A1A)),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Choose your preferred way to pay securely",
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                const SizedBox(height: 30),

                // DIGITAL WALLETS
                _buildSectionTitle("DIGITAL WALLETS"),
                _buildPaymentOption(
                  id: 'Apple Pay',
                  title: "Apple Pay",
                  subtitle: "Fast and secure checkout",
                  iconPath: Icons.apple, // Có thể thay bằng Image.asset logo iOS
                  iconColor: Colors.black,
                ),
                _buildPaymentOption(
                  id: 'Google Pay',
                  title: "Google Pay",
                  subtitle: "Use your saved Google cards",
                  iconPath: Icons.android, // Có thể thay bằng Image.asset logo Android
                  iconColor: Colors.redAccent,
                ),

                const SizedBox(height: 25),

                // SAVED CARDS
                _buildSectionTitle("SAVED CARDS", showInfo: true),
                _buildPaymentOption(
                  id: 'Visa',
                  title: "Visa",
                  subtitle: "•••• •••• •••• 1234",
                  caption: "Expires 12/26",
                  isDefault: true,
                  iconPath: Icons.credit_card,
                  iconColor: Colors.blue.shade800,
                ),
                _buildPaymentOption(
                  id: 'Mastercard',
                  title: "Mastercard",
                  subtitle: "•••• •••• •••• 5678",
                  caption: "Expires 09/25",
                  iconPath: Icons.credit_card_off_outlined,
                  iconColor: Colors.orange,
                ),

                const SizedBox(height: 15),

                // Nút Add New Card với viền đứt đoạn
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    side: const BorderSide(color: Color(0xFFF2426E), width: 1, style: BorderStyle.solid),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.add_card, color: Color(0xFFF2426E), size: 20),
                      SizedBox(width: 10),
                      Text("Add New Card", style: TextStyle(color: Color(0xFFF2426E), fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Footer với thông tin bảo mật và Nút xác nhận
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.lock, color: Colors.grey, size: 16),
                    SizedBox(width: 8),
                    Text("SSL SECURE ENCRYPTION", style: TextStyle(color: Colors.grey, fontSize: 10, letterSpacing: 1)),
                  ],
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF2426E),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      elevation: 0,
                    ),
                    child: const Text(
                      "Confirm Payment Method",
                      style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, {bool showInfo = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15, left: 5),
      child: Row(
        children: [
          Text(title, style: const TextStyle(color: Color(0xFFF2426E), fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
          if (showInfo) const Spacer(),
          if (showInfo) const Icon(Icons.info_outline, color: Colors.grey, size: 16),
        ],
      ),
    );
  }

  Widget _buildPaymentOption({
    required String id,
    required String title,
    required String subtitle,
    required IconData iconPath,
    required Color iconColor,
    String? caption,
    bool isDefault = false,
  }) {
    bool isSelected = selectedMethod == id;

    return GestureDetector(
      onTap: () => setState(() => selectedMethod = id),
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? const Color(0xFFF2426E) : Colors.transparent, width: 1.5),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4)),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(12)),
              child: Icon(iconPath, color: iconColor, size: 28),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      if (isDefault) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(10)),
                          child: Text("Default", style: TextStyle(color: Colors.blue.shade700, fontSize: 10, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 13)),
                  if (caption != null) Text(caption, style: const TextStyle(color: Colors.grey, fontSize: 11)),
                ],
              ),
            ),
            Icon(
              isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: isSelected ? const Color(0xFFF2426E) : Colors.grey.shade300,
            ),
          ],
        ),
      ),
    );
  }
}