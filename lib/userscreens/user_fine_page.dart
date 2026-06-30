// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:intl/intl.dart';
//
// class UserFineScreen extends StatelessWidget {
//   const UserFineScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final user = FirebaseAuth.instance.currentUser;
//
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5),
//       appBar: AppBar(
//         backgroundColor: Colors.black,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: const Text("My Fines", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
//         centerTitle: true,
//       ),
//       body: user == null
//           ? const Center(child: Text("Please Login"))
//           : StreamBuilder<QuerySnapshot>(
//         stream: FirebaseFirestore.instance
//             .collection('fines')
//             .where('uid', isEqualTo: user.uid) // Filter by Current User
//             .orderBy('timestamp', descending: true)
//             .snapshots(),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator(color: Colors.black));
//           }
//
//           if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
//             return _buildEmptyState();
//           }
//
//           var fines = snapshot.data!.docs;
//           double totalPending = 0;
//
//           // Calculate Total
//           for (var doc in fines) {
//             if (doc['status'] == 'Pending') {
//               totalPending += (doc['amount'] as num).toDouble();
//             }
//           }
//
//           return Column(
//             children: [
//               // Summary Card
//               _buildTotalCard(totalPending),
//
//               // List of Fines
//               Expanded(
//                 child: ListView.builder(
//                   padding: const EdgeInsets.all(16),
//                   itemCount: fines.length,
//                   itemBuilder: (context, index) {
//                     var data = fines[index].data() as Map<String, dynamic>;
//                     return _buildFineCard(data);
//                   },
//                 ),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildTotalCard(double total) {
//     return Container(
//       width: double.infinity,
//       margin: const EdgeInsets.all(16),
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.black,
//         borderRadius: BorderRadius.circular(15),
//         boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 5))],
//       ),
//       child: Column(
//         children: [
//           const Text("Total Pending Fines", style: TextStyle(color: Colors.white70, fontSize: 14)),
//           const SizedBox(height: 5),
//           Text("₹ ${total.toStringAsFixed(0)}", style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildFineCard(Map<String, dynamic> data) {
//     bool isPaid = data['status'] == 'Paid';
//     Timestamp? t = data['timestamp'];
//     String date = t != null ? DateFormat('dd MMM yyyy').format(t.toDate()) : "-";
//
//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [BoxShadow(color: Colors.grey.shade200, blurRadius: 5, offset: const Offset(0, 2))],
//       ),
//       child: Row(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(12),
//             decoration: BoxDecoration(
//               color: isPaid ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
//               shape: BoxShape.circle,
//             ),
//             child: Icon(Icons.receipt_long, color: isPaid ? Colors.green : Colors.red),
//           ),
//           const SizedBox(width: 15),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(data['reason'] ?? "Fine", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//                 const SizedBox(height: 4),
//                 Text(date, style: const TextStyle(color: Colors.grey, fontSize: 12)),
//               ],
//             ),
//           ),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               Text("₹${data['amount']}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//               const SizedBox(height: 4),
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                 decoration: BoxDecoration(
//                   color: isPaid ? Colors.green : Colors.red,
//                   borderRadius: BorderRadius.circular(4),
//                 ),
//                 child: Text(
//                   data['status'] ?? "Pending",
//                   style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildEmptyState() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(Icons.thumb_up_alt_outlined, size: 80, color: Colors.grey.shade300),
//           const SizedBox(height: 15),
//           Text("No Fines!", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey.shade400)),
//           const SizedBox(height: 5),
//           Text("Good job keeping the rules.", style: TextStyle(color: Colors.grey.shade400)),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';

import 'finepaymentscreen.dart';
import 'finerecieptcsreen.dart';
       // We will create this next

class UserFineScreen extends StatelessWidget {
  const UserFineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("My Fines", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: user == null
          ? const Center(child: Text("Please Login"))
          : StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('fines')
            .where('uid', isEqualTo: user.uid)
            .orderBy('timestamp', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Colors.black));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No fines assigned."));
          }

          var fines = snapshot.data!.docs;
          double totalPending = 0;

          for (var doc in fines) {
            if (doc['status'] == 'Pending') {
              totalPending += (doc['amount'] as num).toDouble();
            }
          }

          return Column(
            children: [
              _buildTotalCard(totalPending),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: fines.length,
                  itemBuilder: (context, index) {
                    var doc = fines[index];
                    var data = doc.data() as Map<String, dynamic>;
                    // Pass doc.id for updates
                    return _buildFineCard(context, data, doc.id);
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTotalCard(double total) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: Column(
        children: [
          const Text("Total Pending Fines", style: TextStyle(color: Colors.white70, fontSize: 14)),
          const SizedBox(height: 5),
          Text("₹ ${total.toStringAsFixed(0)}", style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildFineCard(BuildContext context, Map<String, dynamic> data, String fineId) {
    bool isPaid = data['status'] == 'Paid';
    Timestamp? t = data['timestamp'];
    String date = t != null ? DateFormat('dd MMM yyyy').format(t.toDate()) : "-";
    double amount = (data['amount'] as num).toDouble();

    return GestureDetector(
      onTap: () {
        if (isPaid) {
          // If Paid -> Show Receipt directly
          Navigator.push(context, MaterialPageRoute(builder: (context) => FineReceiptScreen(fineId: fineId, data: data)));
        } else {
          // If Pending -> Go to Payment Screen
          Navigator.push(context, MaterialPageRoute(builder: (context) => FinePaymentMethodScreen(fineId: fineId, amount: amount, reason: data['reason'])));
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: isPaid ? null : Border.all(color: Colors.red.withOpacity(0.3)), // Red border if pending
          boxShadow: [BoxShadow(color: Colors.grey.shade200, blurRadius: 5, offset: const Offset(0, 2))],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isPaid ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.receipt_long, color: isPaid ? Colors.green : Colors.red),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(data['reason'] ?? "Fine", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(date, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                  if (!isPaid)
                    const Padding(
                      padding: EdgeInsets.only(top: 4.0),
                      child: Text("Tap to Pay Now", style: TextStyle(color: Colors.blue, fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text("₹$amount", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: isPaid ? Colors.green : Colors.red,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    isPaid ? "Paid" : "Pay Now",
                    style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}