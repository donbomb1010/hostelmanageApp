// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:intl/intl.dart';
//
// class MyPaymentsScreen extends StatelessWidget {
//   const MyPaymentsScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final user = FirebaseAuth.instance.currentUser;
//
//     return Scaffold(
//       backgroundColor: const Color(0xFFF8F9FB),
//       appBar: AppBar(
//         backgroundColor: Colors.black,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: const Text("My Payments", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
//         centerTitle: true,
//       ),
//       body: user == null
//           ? const Center(child: Text("Please Login"))
//           : StreamBuilder<QuerySnapshot>(
//         // 1. FETCH USER'S BOOKING (To know start date & rent)
//         stream: FirebaseFirestore.instance
//             .collection('bookings')
//             .where('userId', isEqualTo: user.uid)
//             .orderBy('checkInDate', descending: true)
//             .snapshots(),
//         builder: (context, bookingSnapshot) {
//           if (bookingSnapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator(color: Colors.black));
//           }
//
//           if (!bookingSnapshot.hasData || bookingSnapshot.data!.docs.isEmpty) {
//             return const Center(child: Text("No active booking found."));
//           }
//
//           // Get the latest booking details
//           final bookingDoc = bookingSnapshot.data!.docs.first;
//           final bookingData = bookingDoc.data() as Map<String, dynamic>;
//
//           // --- AUTOMATIC DATE LOGIC ---
//           Timestamp checkInTs = bookingData['checkInDate'];
//           DateTime checkInDate = checkInTs.toDate();
//           DateTime now = DateTime.now();
//
//           // Calculate days passed since check-in
//           final difference = now.difference(checkInDate).inDays;
//
//           // Show Due Card only if 30 days have passed
//           bool isDue = difference >= 30;
//
//           // Prepare next due date string (e.g., "05 Nov")
//           // If due, date is Today. If not due, date is CheckIn + 30 days.
//           DateTime nextDueDate = isDue ? now : checkInDate.add(const Duration(days: 30));
//           String dueMonth = DateFormat('MMMM yyyy').format(nextDueDate);
//
//           return StreamBuilder<QuerySnapshot>(
//             // 2. FETCH PAYMENT HISTORY to see if already paid
//             stream: FirebaseFirestore.instance
//                 .collection('payments')
//                 .where('userId', isEqualTo: user.uid)
//                 .orderBy('paidDate', descending: true)
//                 .snapshots(),
//             builder: (context, paymentSnapshot) {
//
//               // Logic: If 'isDue' is true, check if we ALREADY paid for this month.
//               // If latest payment is within last 30 days, assume paid.
//               if (isDue && paymentSnapshot.hasData && paymentSnapshot.data!.docs.isNotEmpty) {
//                 final latestPayment = paymentSnapshot.data!.docs.first.data() as Map<String, dynamic>;
//                 Timestamp paidTs = latestPayment['paidDate'];
//                 if (now.difference(paidTs.toDate()).inDays < 30) {
//                   isDue = false; // Already paid this cycle
//                 }
//               }
//
//               return SingleChildScrollView(
//                 padding: const EdgeInsets.all(20),
//                 child: Column(
//                   children: [
//                     // --- 3. SHOW DUE CARD (AUTOMATIC) ---
//                     if (isDue)
//                       _buildDueCard(
//                           context,
//                           bookingData,
//                           dueMonth
//                       )
//                     else
//                       Container(
//                         width: double.infinity,
//                         padding: const EdgeInsets.all(20),
//                         decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(12)),
//                         child: const Center(child: Text("No Pending Dues! 🎉", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold))),
//                       ),
//
//                     const SizedBox(height: 30),
//
//                     // --- 4. HISTORY SECTION ---
//                     const Align(
//                       alignment: Alignment.centerLeft,
//                       child: Text("Payment History", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                     ),
//                     const SizedBox(height: 16),
//
//                     // 1. Initial Booking Payment
//                     _buildHistoryTile(
//                         "Booking Payment",
//                         bookingData['totalAmount'] ?? 0,
//                         checkInDate
//                     ),
//
//                     // 2. Monthly Rent Payments
//                     if (paymentSnapshot.hasData)
//                       ...paymentSnapshot.data!.docs.map((doc) {
//                         final pData = doc.data() as Map<String, dynamic>;
//                         return _buildHistoryTile(
//                           pData['month'] ?? "Monthly Rent",
//                           pData['amount'] ?? 0,
//                           (pData['paidDate'] as Timestamp).toDate(),
//                         );
//                       }).toList(),
//                   ],
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
//
//   // --- PAST DESIGN: DUE CARD ---
//   Widget _buildDueCard(BuildContext context, Map<String, dynamic> bookingData, String dueMonth) {
//     // Calculate Amounts
//     double rent = double.tryParse(bookingData['totalAmount'].toString()) ?? 5000;
//     double mess = 3000; // Fixed mess charge
//     double total = rent + mess;
//     String dueDateStr = DateFormat('dd MMM').format(DateTime.now()); // Due Today
//
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 5))],
//       ),
//       child: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(20),
//             child: Column(
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text("DUE FOR", style: TextStyle(color: Colors.grey[400], fontSize: 12, fontWeight: FontWeight.bold)),
//                         const SizedBox(height: 4),
//                         Text(dueMonth, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                       ],
//                     ),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.end,
//                       children: [
//                         Text("DUE DATE", style: TextStyle(color: Colors.grey[400], fontSize: 12, fontWeight: FontWeight.bold)),
//                         const SizedBox(height: 4),
//                         Text(dueDateStr, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.redAccent)),
//                       ],
//                     ),
//                   ],
//                 ),
//                 const Padding(padding: EdgeInsets.symmetric(vertical: 20), child: Divider()),
//
//                 _buildRow("Room Rent", rent),
//                 const SizedBox(height: 12),
//                 _buildRow("Mess Charges", mess),
//                 const SizedBox(height: 12),
//                 _buildRow("Late Fee", 0),
//
//                 const SizedBox(height: 20),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     const Text("Total Payable", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//                     Text("₹${NumberFormat('#,##0').format(total)}", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//
//           // PAY BUTTON
//           GestureDetector(
//             onTap: () async {
//               ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Processing Payment...")));
//
//               final user = FirebaseAuth.instance.currentUser;
//               if (user != null) {
//                 // Add to Payments Collection
//                 await FirebaseFirestore.instance.collection('payments').add({
//                   'userId': user.uid,
//                   'month': dueMonth,
//                   'amount': total,
//                   'rentAmount': rent,
//                   'messAmount': mess,
//                   'paidDate': FieldValue.serverTimestamp(),
//                   'status': 'Paid'
//                 });
//
//                 ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Paid Successfully!"), backgroundColor: Colors.green));
//               }
//             },
//             child: Container(
//               width: double.infinity,
//               padding: const EdgeInsets.symmetric(vertical: 18),
//               decoration: const BoxDecoration(
//                 color: Colors.black,
//                 borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20), bottomRight: Radius.circular(20)),
//               ),
//               child: Center(
//                 child: Text("Proceed to Pay ₹${NumberFormat('#,##0').format(total)}", style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
//
//   // --- PAST DESIGN: HISTORY TILE ---
//   Widget _buildHistoryTile(String title, dynamic amount, DateTime date) {
//     double amt = double.tryParse(amount.toString()) ?? 0;
//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Row(
//             children: [
//               Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(8)), child: const Icon(Icons.receipt_long, color: Colors.green)),
//               const SizedBox(width: 16),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
//                   const SizedBox(height: 4),
//                   Text("Paid on ${DateFormat('dd MMM yyyy').format(date)}", style: const TextStyle(color: Colors.grey, fontSize: 12)),
//                 ],
//               ),
//             ],
//           ),
//           Text("₹${NumberFormat('#,##0').format(amt)}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildRow(String label, double amount) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
//         Text("₹${NumberFormat('#,##0').format(amount)}", style: const TextStyle(fontWeight: FontWeight.bold)),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';

// IMPORT THE NEW RECEIPT SCREEN
import 'payment_receipt_screen.dart';

class MyPaymentsScreen extends StatelessWidget {
  const MyPaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("My Payments", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: user == null
          ? const Center(child: Text("Please Login"))
          : StreamBuilder<QuerySnapshot>(
        // 1. FETCH USER'S BOOKING (To know start date & rent)
        stream: FirebaseFirestore.instance
            .collection('bookings')
            .where('userId', isEqualTo: user.uid)
            .orderBy('checkInDate', descending: true)
            .snapshots(),
        builder: (context, bookingSnapshot) {
          if (bookingSnapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Colors.black));
          }

          if (!bookingSnapshot.hasData || bookingSnapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No active booking found."));
          }

          // Get the latest booking details
          final bookingDoc = bookingSnapshot.data!.docs.first;
          final bookingData = bookingDoc.data() as Map<String, dynamic>;

          // --- AUTOMATIC DATE LOGIC ---
          Timestamp checkInTs = bookingData['checkInDate'];
          DateTime checkInDate = checkInTs.toDate();
          DateTime now = DateTime.now();

          // Calculate days passed since check-in
          final difference = now.difference(checkInDate).inDays;

          // Show Due Card only if 30 days have passed
          bool isDue = difference >= 30;

          // Prepare next due date string (e.g., "05 Nov")
          DateTime nextDueDate = isDue ? now : checkInDate.add(const Duration(days: 30));
          String dueMonth = DateFormat('MMMM yyyy').format(nextDueDate);

          return StreamBuilder<QuerySnapshot>(
            // 2. FETCH PAYMENT HISTORY to see if already paid
            stream: FirebaseFirestore.instance
                .collection('payments')
                .where('userId', isEqualTo: user.uid)
                .orderBy('paidDate', descending: true)
                .snapshots(),
            builder: (context, paymentSnapshot) {

              if (isDue && paymentSnapshot.hasData && paymentSnapshot.data!.docs.isNotEmpty) {
                final latestPayment = paymentSnapshot.data!.docs.first.data() as Map<String, dynamic>;
                Timestamp paidTs = latestPayment['paidDate'];
                if (now.difference(paidTs.toDate()).inDays < 30) {
                  isDue = false; // Already paid this cycle
                }
              }

              return SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // --- 3. SHOW DUE CARD (AUTOMATIC) ---
                    if (isDue)
                      _buildDueCard(
                          context,
                          bookingData,
                          dueMonth
                      )
                    else
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(12)),
                        child: const Center(child: Text("No Pending Dues! 🎉", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold))),
                      ),

                    const SizedBox(height: 30),

                    // --- 4. HISTORY SECTION ---
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text("Payment History", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(height: 16),

                    // 1. Initial Booking Payment
                    _buildHistoryTile(
                        context,
                        "Booking Payment",
                        bookingData['totalAmount'] ?? 0,
                        checkInDate,
                        "BKG-${bookingDoc.id.substring(0,6).toUpperCase()}" // Fake TXN ID for Booking
                    ),

                    // 2. Monthly Rent Payments
                    if (paymentSnapshot.hasData)
                      ...paymentSnapshot.data!.docs.map((doc) {
                        final pData = doc.data() as Map<String, dynamic>;
                        return _buildHistoryTile(
                            context,
                            pData['month'] ?? "Monthly Rent",
                            pData['amount'] ?? 0,
                            (pData['paidDate'] as Timestamp).toDate(),
                            "TXN-${doc.id.substring(0,6).toUpperCase()}" // Fake TXN ID based on Doc ID
                        );
                      }).toList(),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  // --- DUE CARD ---
  Widget _buildDueCard(BuildContext context, Map<String, dynamic> bookingData, String dueMonth) {
    double rent = double.tryParse(bookingData['totalAmount'].toString()) ?? 5000;
    double mess = 3000;
    double total = rent + mess;
    String dueDateStr = DateFormat('dd MMM').format(DateTime.now());

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 5))],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("DUE FOR", style: TextStyle(color: Colors.grey[400], fontSize: 12, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text(dueMonth, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text("DUE DATE", style: TextStyle(color: Colors.grey[400], fontSize: 12, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text(dueDateStr, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.redAccent)),
                      ],
                    ),
                  ],
                ),
                const Padding(padding: EdgeInsets.symmetric(vertical: 20), child: Divider()),
                _buildRow("Room Rent", rent),
                const SizedBox(height: 12),
                _buildRow("Mess Charges", mess),
                const SizedBox(height: 12),
                _buildRow("Late Fee", 0),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Total Payable", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    Text("₹${NumberFormat('#,##0').format(total)}", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
                  ],
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () async {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Processing Payment...")));
              final user = FirebaseAuth.instance.currentUser;
              if (user != null) {
                await FirebaseFirestore.instance.collection('payments').add({
                  'userId': user.uid,
                  'month': dueMonth,
                  'amount': total,
                  'rentAmount': rent,
                  'messAmount': mess,
                  'paidDate': FieldValue.serverTimestamp(),
                  'status': 'Paid'
                });
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Paid Successfully!"), backgroundColor: Colors.green));
              }
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 18),
              decoration: const BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20), bottomRight: Radius.circular(20)),
              ),
              child: Center(
                child: Text("Proceed to Pay ₹${NumberFormat('#,##0').format(total)}", style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          )
        ],
      ),
    );
  }

  // --- UPDATED HISTORY TILE (Now Clickable) ---
  Widget _buildHistoryTile(BuildContext context, String title, dynamic amount, DateTime date, String transactionId) {
    double amt = double.tryParse(amount.toString()) ?? 0;

    return GestureDetector(
      onTap: () {
        // Navigate to Receipt Screen on Tap
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PaymentReceiptScreen(
              title: title,
              amount: amt,
              date: date,
              transactionId: transactionId,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4, offset: const Offset(0, 2))],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(8)),
                    child: const Icon(Icons.receipt_long, color: Colors.green)
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    const SizedBox(height: 4),
                    Text("Paid on ${DateFormat('dd MMM yyyy').format(date)}", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    const SizedBox(height: 2),
                    const Text("Tap to view receipt", style: TextStyle(color: Colors.blue, fontSize: 10, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
            Text("₹${NumberFormat('#,##0').format(amt)}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(String label, double amount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
        Text("₹${NumberFormat('#,##0').format(amount)}", style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}