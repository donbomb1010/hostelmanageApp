import 'package:flutter/material.dart';

import 'finerecieptcsreen.dart';

class FinePaymentSuccessScreen extends StatelessWidget {
  final double amount;
  final String fineId;

  const FinePaymentSuccessScreen({super.key, required this.amount, required this.fineId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, color: Colors.green, size: 100),
              const SizedBox(height: 20),
              const Text("Payment Successful!", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text("You have successfully paid ₹$amount", style: const TextStyle(color: Colors.grey)),
              const SizedBox(height: 40),

              // View Receipt Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    // Fetch fresh data implicitly by navigating or passing known data
                    // For simplicity, we navigate to Receipt with ID, let Receipt fetch data or pass placeholder
                    // To properly view receipt, we need data.
                    // Since we just updated it, we can pass basic info or fetch.
                    // Let's navigate back to My Fines (which will refresh) then open receipt,
                    // OR just push receipt. Let's push receipt.

                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => FineReceiptScreen(fineId: fineId))
                    );
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                  child: const Text("View Receipt", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 15),
              TextButton(
                onPressed: () => Navigator.pop(context), // Go back to Fines list
                child: const Text("Close", style: TextStyle(color: Colors.grey)),
              )
            ],
          ),
        ),
      ),
    );
  }
}