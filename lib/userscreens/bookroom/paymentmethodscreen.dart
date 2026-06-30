import 'package:flutter/material.dart';

import 'confirmpaymentscreen.dart';

class PaymentMethodScreen extends StatefulWidget {
  final double amount; // Optional: Pass amount to display
  final String roomNumber;

  const PaymentMethodScreen({super.key, this.amount = 5000,required this.roomNumber});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  int _selectedIndex = -1; // -1 means nothing selected

  // Data for the list
  final List<Map<String, dynamic>> _methods = [
    {
      'icon': Icons.currency_rupee,
      'title': 'UPI',
      'subtitle': 'Pay instantly using your UPI ID'
    },
    {
      'icon': Icons.credit_card,
      'title': 'Credit/Debit Card',
      'subtitle': 'Pay with your credit or debit card'
    },
    {
      'icon': Icons.account_balance,
      'title': 'Net Banking',
      'subtitle': 'Pay securely through your bank account'
    },
    {
      'icon': Icons.account_balance_wallet,
      'title': 'Digital Wallets',
      'subtitle': 'Use your preferred digital wallet'
    },
  ];

  // Inside payment_method_screen.dart

  void _handleContinue() {
    if (_selectedIndex == -1) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please select a method")));
      return;
    }

    // Navigate to ConfirmPaymentScreen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ConfirmPaymentScreen(
          roomRent: widget.amount, // Pass the Rent amount
          paymentMethod: _methods[_selectedIndex]['title'],
          roomNumber: widget.roomNumber,// Pass selected method name
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Select Payment Method",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Text
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 24, 20, 10),
            child: Text(
              "Payment Methods",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          // List of Options
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              itemCount: _methods.length,
              separatorBuilder: (ctx, i) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                return _buildPaymentOption(index);
              },
            ),
          ),

          // Bottom Button
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: _handleContinue,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text(
                  "Continue",
                  style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentOption(int index) {
    final data = _methods[index];
    final bool isSelected = _selectedIndex == index;

    return InkWell(
      onTap: () => setState(() => _selectedIndex = index),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? Colors.green.shade50 : Colors.white, // Highlight if selected
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.green : Colors.transparent, // Green border if selected
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            // Icon Box
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFFEEF5F2), // Light greenish grey from image
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(data['icon'], color: Colors.black87),
            ),
            const SizedBox(width: 16),

            // Text Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data['title'],
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    data['subtitle'],
                    style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF6E9F88), // Muted Green text color from image
                        fontWeight: FontWeight.w500
                    ),
                  ),
                ],
              ),
            ),

            // Optional Radio Circle to show selection state clearly
            if (isSelected)
              const Icon(Icons.check_circle, color: Colors.green, size: 24),
          ],
        ),
      ),
    );
  }
}