import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'finesucces.dart'; // We create this next

class FinePaymentMethodScreen extends StatefulWidget {
  final String fineId;
  final double amount;
  final String reason;

  const FinePaymentMethodScreen({super.key, required this.fineId, required this.amount, required this.reason});

  @override
  State<FinePaymentMethodScreen> createState() => _FinePaymentMethodScreenState();
}

class _FinePaymentMethodScreenState extends State<FinePaymentMethodScreen> {
  bool _isLoading = false;

  // Simulate Payment Processing
  Future<void> _processPayment(String method) async {
    setState(() => _isLoading = true);

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    try {
      // UPDATE FIRESTORE: Mark fine as Paid
      await FirebaseFirestore.instance.collection('fines').doc(widget.fineId).update({
        'status': 'Paid',
        'paidAt': FieldValue.serverTimestamp(),
        'paymentMethod': method,
        'transactionId': "TXN${DateTime.now().millisecondsSinceEpoch}", // Fake TXN ID
      });

      if (mounted) {
        // Navigate to Success Screen
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => FinePaymentSuccessScreen(
                amount: widget.amount,
                fineId: widget.fineId
            ),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Payment Failed: $e")));
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("Pay Fine", style: TextStyle(color: Colors.white)), backgroundColor: Colors.black, leading: const BackButton(color: Colors.white)),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.black))
          : Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Payment Summary", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(10)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(widget.reason, style: const TextStyle(fontWeight: FontWeight.bold)),
                    const Text("Fine Charges", style: TextStyle(color: Colors.grey, fontSize: 12)),
                  ]),
                  Text("₹${widget.amount}", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.red)),
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Text("Select Payment Method", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),

            _buildMethodTile("UPI / GPay / PhonePe", Icons.qr_code, () => _processPayment("UPI")),
            _buildMethodTile("Credit / Debit Card", Icons.credit_card, () => _processPayment("Card")),
            _buildMethodTile("Net Banking", Icons.account_balance, () => _processPayment("NetBanking")),
          ],
        ),
      ),
    );
  }

  Widget _buildMethodTile(String title, IconData icon, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: BorderSide(color: Colors.grey.shade300)),
      child: ListTile(
        leading: Icon(icon, color: Colors.black),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }
}