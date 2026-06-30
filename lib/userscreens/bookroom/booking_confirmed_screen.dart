// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:intl/intl.dart';
//
// import '../../rootscreen.dart'; // Add intl to pubspec.yaml
//
// class BookingConfirmedScreen extends StatelessWidget {
//   final String bookingId;
//
//   const BookingConfirmedScreen({super.key, required this.bookingId});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.black,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: const Text(
//           "Booking Confirmed",
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//       ),
//       body: FutureBuilder<DocumentSnapshot>(
//         future: FirebaseFirestore.instance.collection('bookings').doc(bookingId).get(),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator(color: Colors.black));
//           }
//
//           if (!snapshot.hasData || !snapshot.data!.exists) {
//             return const Center(child: Text("Booking not found"));
//           }
//
//           var bookingData = snapshot.data!.data() as Map<String, dynamic>;
//           String roomNumber = bookingData['roomNumber'] ?? 'Unknown';
//           // Use checkInDate if available, otherwise default to current date
//           Timestamp? checkInTimestamp = bookingData['checkInDate'];
//           String checkInDate = checkInTimestamp != null
//               ? DateFormat('MMMM dd, yyyy').format(checkInTimestamp.toDate())
//               : DateFormat('MMMM dd, yyyy').format(DateTime.now());
//
//           double totalAmount = (bookingData['totalAmount'] ?? 0).toDouble();
//
//           return SingleChildScrollView(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const SizedBox(height: 40),
//                 // Success Icon
//                 Container(
//                   width: 80,
//                   height: 80,
//                   decoration: BoxDecoration(
//                     color: Colors.green.shade50,
//                     shape: BoxShape.circle,
//                   ),
//                   child: const Icon(Icons.check, color: Colors.green, size: 40),
//                 ),
//                 const SizedBox(height: 24),
//
//                 // Success Message
//                 const Text(
//                   "Room Booked\nSuccessfully! 🎉",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, height: 1.2),
//                 ),
//                 const SizedBox(height: 40),
//
//                 // Booking Details Card
//                 Container(
//                   margin: const EdgeInsets.symmetric(horizontal: 20),
//                   padding: const EdgeInsets.all(20),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(16),
//                     border: Border.all(color: Colors.grey.shade200),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.05),
//                         blurRadius: 10,
//                         offset: const Offset(0, 4),
//                       )
//                     ],
//                   ),
//                   child: Column(
//                     children: [
//                       _buildDetailRow("Room Number", roomNumber),
//                       const SizedBox(height: 16),
//                       _buildDetailRow("Check-in Date", checkInDate),
//                       const SizedBox(height: 16),
//                       _buildDetailRow("Booking ID", bookingId), // Display the actual document ID
//                       const SizedBox(height: 16),
//                       const Divider(),
//                       const SizedBox(height: 16),
//                       _buildDetailRow("Total Amount Paid", "₹${NumberFormat('#,##0.00').format(totalAmount)}", isBold: true),
//                     ],
//                   ),
//                 ),
//
//                 const SizedBox(height: 60),
//
//                 // Action Buttons
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 20),
//                   child: Column(
//                     children: [
//                       SizedBox(
//                         width: double.infinity,
//                         height: 50,
//                         child: ElevatedButton(
//                           onPressed: () {
//                             // Navigate to My Bookings Screen (to be implemented)
//                             ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Navigating to My Bookings...")));
//                           },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.black,
//                             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//                           ),
//                           child: const Text("View My Bookings", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
//                         ),
//                       ),
//                       const SizedBox(height: 16),
//                       SizedBox(
//                         width: double.infinity,
//                         height: 50,
//                         child: OutlinedButton(
//                           // In booking_confirmed_screen.dart (or wherever you finalize the booking)
//
//                           onPressed: () async {
//                             // 1. Update User Profile with Room Details
//                             final uid = FirebaseAuth.instance.currentUser!.uid;
//
//                             await FirebaseFirestore.instance.collection('users').doc(uid).update({
//                               'roomNumber': '101', // The room they just booked
//                               'block': 'A',
//                               'floor': '1',
//                               'bed': '1', // Assign bed if needed
//                               // Add other details needed for Home Screen
//                             });
//
//                             // 2. Navigate to Root (which will now see the room and show Home)
//                             if (context.mounted) {
//                               Navigator.pushReplacement(
//                                   context,
//                                   MaterialPageRoute(builder: (context) => const RootScreen())
//                               );
//                             }
//                           },
//                           style: OutlinedButton.styleFrom(
//                             side: const BorderSide(color: Colors.black, width: 1.5),
//                             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//                           ),
//                           child: const Text("Go to Dashboard", style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 40),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildDetailRow(String label, String value, {bool isBold = false}) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
//         Text(
//           value,
//           style: TextStyle(
//             color: Colors.black,
//             fontSize: 14,
//             fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

import '../../rootscreen.dart';
import '../bookingreciptscreen.dart';

class BookingConfirmedScreen extends StatelessWidget {
  final String bookingId;

  const BookingConfirmedScreen({super.key, required this.bookingId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Booking Confirmed",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: FutureBuilder<DocumentSnapshot>(
        future: FirebaseFirestore.instance.collection('bookings').doc(bookingId).get(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Colors.black));
          }

          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(child: Text("Booking not found"));
          }

          var bookingData = snapshot.data!.data() as Map<String, dynamic>;

          // 1. GET REAL ROOM NUMBER FROM BOOKING
          String roomNumber = bookingData['roomNumber'] ?? 'Unknown';

          Timestamp? checkInTimestamp = bookingData['checkInDate'];
          String checkInDate = checkInTimestamp != null
              ? DateFormat('MMMM dd, yyyy').format(checkInTimestamp.toDate())
              : DateFormat('MMMM dd, yyyy').format(DateTime.now());

          double totalAmount = (bookingData['totalAmount'] ?? 0).toDouble();

          return SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                // Success Icon
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check, color: Colors.green, size: 40),
                ),
                const SizedBox(height: 24),

                // Success Message
                const Text(
                  "Room Booked\nSuccessfully! 🎉",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, height: 1.2),
                ),
                const SizedBox(height: 40),

                // Booking Details Card
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade200),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      )
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildDetailRow("Room Number", roomNumber),
                      const SizedBox(height: 16),
                      _buildDetailRow("Check-in Date", checkInDate),
                      const SizedBox(height: 16),
                      _buildDetailRow("Booking ID", bookingId),
                      const SizedBox(height: 16),
                      const Divider(),
                      const SizedBox(height: 16),
                      _buildDetailRow("Total Amount Paid", "₹${NumberFormat('#,##0.00').format(totalAmount)}", isBold: true),
                    ],
                  ),
                ),

                const SizedBox(height: 60),

                // Action Buttons
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                          // Navigate to the Receipt Screen and pass the data
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => BookingReceiptScreen(
                                bookingId: bookingId,
                                bookingData: bookingData,
                              ),
                            ),
                          );
                        },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          ),
                          child: const Text("View Receipt", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: OutlinedButton(
                          onPressed: () async {
                            final user = FirebaseAuth.instance.currentUser;
                            if (user != null) {
                              // 2. UPDATE USER PROFILE WITH REAL ROOM NUMBER
                              // We only update roomNumber.
                              // The Home Screen will fetch Floor/Block using this number automatically.
                              await FirebaseFirestore.instance.collection('users').doc(user.uid).update({
                                'roomNumber': roomNumber,
                                // 'block': 'A', // Only add if your bookingData contains block info
                              });

                              // 3. Navigate to Root Screen (User will now see Home Screen instead of Booking)
                              if (context.mounted) {
                                Navigator.pushAndRemoveUntil(
                                    context,
                                    MaterialPageRoute(builder: (context) => const RootScreen()),
                                        (route) => false // Remove back history
                                );
                              }
                            }
                          },
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.black, width: 1.5),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          ),
                          child: const Text("Go to Dashboard", style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
        Text(
          value,
          style: TextStyle(
            color: Colors.black,
            fontSize: 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}