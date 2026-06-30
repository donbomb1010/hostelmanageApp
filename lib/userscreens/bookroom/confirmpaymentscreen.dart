// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart'; // Import for User ID
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'booking_confirmed_screen.dart';
//
// class ConfirmPaymentScreen extends StatelessWidget {
//   final double roomRent;
//   final String paymentMethod;
//   final String roomNumber; // Added to identify the room
//
//   const ConfirmPaymentScreen({
//     super.key,
//     required this.roomRent,
//     required this.paymentMethod,
//     required this.roomNumber, // Receive room number
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     // 1. Define Fixed Charges
//     const double laundryFee = 3000;
//     const double messFee = 5000;
//
//     // 2. Calculate Total
//     final double totalAmount = roomRent + laundryFee + messFee;
//
//     // Date Formatter
//     final String todayDate = DateFormat('dd-MM-yyyy').format(DateTime.now());
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.black,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: const Text(
//           "Confirm Payment",
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Date Row
//                   Row(
//                     children: [
//                       const Icon(Icons.calendar_today_outlined, size: 18, color: Colors.grey),
//                       const SizedBox(width: 8),
//                       Text(todayDate, style: const TextStyle(color: Colors.grey, fontSize: 14)),
//                     ],
//                   ),
//                   const SizedBox(height: 20),
//
//                   // Amount Header
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//                     decoration: BoxDecoration(
//                       color: Colors.grey.shade100,
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: const Text(
//                       "Amount",
//                       style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87),
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//
//                   // Charges List
//                   _buildPriceRow("Room Fee ($roomNumber)", roomRent),
//                   const SizedBox(height: 12),
//                   _buildPriceRow("Laundry Service", laundryFee),
//                   const SizedBox(height: 12),
//                   _buildPriceRow("Mess/Food Subscription", messFee),
//                   const SizedBox(height: 12),
//                   _buildPriceRow("WiFi Support", 0, isFree: true),
//
//                   const SizedBox(height: 20),
//                   const Divider(thickness: 1),
//                   const SizedBox(height: 10),
//
//                   // Total Row
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       const Text("Total", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                       Text(
//                         "₹ ${NumberFormat('#,##0').format(totalAmount)}",
//                         style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 30),
//
//                   // Payment Details
//                   const Text("Payment Details:", style: TextStyle(color: Colors.grey, fontSize: 13)),
//                   const SizedBox(height: 8),
//                   Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text("Reference No. :", style: TextStyle(color: Colors.grey, fontSize: 12)),
//                           const Text("pay_QebPFUkvfn1w6q", style: TextStyle(color: Colors.grey, fontSize: 12)),
//                           const SizedBox(height: 4),
//                           Text("Reference Date : $todayDate", style: const TextStyle(color: Colors.grey, fontSize: 12)),
//                         ],
//                       ),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.end,
//                         children: [
//                           Text(paymentMethod, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
//                           const Text("(Razor Pay)", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           // Bottom Buttons
//           Padding(
//             padding: const EdgeInsets.all(20.0),
//             child: Column(
//               children: [
//                 SizedBox(
//                   width: double.infinity,
//                   height: 50,
//                   child: ElevatedButton(
//                     // onPressed: () async {
//                     //   ScaffoldMessenger.of(context).showSnackBar(
//                     //     const SnackBar(content: Text("Processing Payment..."), duration: Duration(seconds: 1)),
//                     //   );
//                     //
//                     //   try {
//                     //     final user = FirebaseAuth.instance.currentUser;
//                     //     if (user == null) return;
//                     //
//                     //     // 1. SAVE BOOKING TO DATABASE
//                     //     DocumentReference ref = await FirebaseFirestore.instance.collection('bookings').add({
//                     //       'roomNumber': roomNumber, // Real Room Number
//                     //       'checkInDate': FieldValue.serverTimestamp(),
//                     //       'totalAmount': totalAmount,
//                     //       'paymentMethod': paymentMethod,
//                     //       'status': 'confirmed',
//                     //       'userId': user.uid, // Real User ID
//                     //     });
//                     //
//                     //     // 2. UPDATE ROOM STATUS TO 'FULL'
//                     //     // Find the room document by roomNumber and update it
//                     //     var roomQuery = await FirebaseFirestore.instance
//                     //         .collection('rooms')
//                     //         .where('roomNumber', isEqualTo: roomNumber)
//                     //         .limit(1)
//                     //         .get();
//                     //
//                     //     if (roomQuery.docs.isNotEmpty) {
//                     //       await roomQuery.docs.first.reference.update({
//                     //         'status': 'full'
//                     //       });
//                     //     }
//                     //
//                     //     // 3. UPDATE USER PROFILE (Assign Room)
//                     //     await FirebaseFirestore.instance.collection('users').doc(user.uid).update({
//                     //       'roomNumber': roomNumber,
//                     //     });
//                     //
//                     //     // 4. NAVIGATE TO SUCCESS SCREEN
//                     //     if (context.mounted) {
//                     //       Navigator.pushReplacement(
//                     //         context,
//                     //         MaterialPageRoute(
//                     //           builder: (context) => BookingConfirmedScreen(bookingId: ref.id),
//                     //         ),
//                     //       );
//                     //     }
//                     //   } catch (e) {
//                     //     ScaffoldMessenger.of(context).showSnackBar(
//                     //       SnackBar(content: Text("Booking Failed: $e"), backgroundColor: Colors.red),
//                     //     );
//                     //   }
//                     // },
//                     // Inside ConfirmPaymentScreen -> ElevatedButton onPressed
//
//                     onPressed: () async {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         const SnackBar(content: Text("Verifying Room Availability..."), duration: Duration(seconds: 1)),
//                       );
//
//                       final user = FirebaseAuth.instance.currentUser;
//                       if (user == null) return;
//
//                       try {
//                         // 1. GET ROOM DATA
//                         var roomCheck = await FirebaseFirestore.instance
//                             .collection('rooms')
//                             .where('roomNumber', isEqualTo: roomNumber)
//                             .limit(1)
//                             .get();
//
//                         if (roomCheck.docs.isEmpty) {
//                           ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Error: Room not found!")));
//                           return;
//                         }
//
//                         var roomDoc = roomCheck.docs.first;
//                         var roomData = roomDoc.data();
//
//                         // 2. CHECK CAPACITY & CURRENT BOOKINGS
//                         int capacity = int.tryParse(roomData['roomCapacity']?.toString() ?? '1') ?? 1;
//
//                         // Count existing bookings for this room
//                         var existingBookings = await FirebaseFirestore.instance
//                             .collection('bookings')
//                             .where('roomNumber', isEqualTo: roomNumber)
//                             .where('status', isEqualTo: 'confirmed')
//                             .get();
//
//                         int currentCount = existingBookings.docs.length;
//
//                         // 3. FINAL AVAILABILITY CHECK
//                         // If room is already full (Bookings >= Capacity) -> STOP
//                         if (currentCount >= capacity) {
//                           _showRoomTakenDialog(context);
//                           return;
//                         }
//
//                         // --- PROCEED TO BOOK ---
//
//                         // 4. Save Booking
//                         DocumentReference ref = await FirebaseFirestore.instance.collection('bookings').add({
//                           'roomNumber': roomNumber,
//                           'checkInDate': FieldValue.serverTimestamp(),
//                           'totalAmount': totalAmount,
//                           'paymentMethod': paymentMethod,
//                           'status': 'confirmed',
//                           'userId': user.uid,
//                         });
//
//                         // 5. SMART STATUS UPDATE
//                         // If (Current Bookings + This New Booking) == Capacity, THEN mark as 'full'
//                         if (currentCount + 1 >= capacity) {
//                           await roomDoc.reference.update({'status': 'full'});
//                         }
//
//                         // 6. Update User Profile
//                         await FirebaseFirestore.instance.collection('users').doc(user.uid).update({
//                           'roomNumber': roomNumber,
//                           'roomBlock': 'A',
//                         });
//
//                         // 7. Success Navigation
//                         if (context.mounted) {
//                           Navigator.pushReplacement(
//                             context,
//                             MaterialPageRoute(builder: (context) => BookingConfirmedScreen(bookingId: ref.id)),
//                           );
//                         }
//
//                       } catch (e) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(content: Text("Booking Failed: $e"), backgroundColor: Colors.red),
//                         );
//                       }
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.black,
//                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                     ),
//                     child: const Text("Confirm and Pay", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 SizedBox(
//                   width: double.infinity,
//                   height: 50,
//                   child: ElevatedButton(
//                     onPressed: () => Navigator.pop(context),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xFFE0E6E4),
//                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                       elevation: 0,
//                     ),
//                     child: const Text("Change Payment Method", style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildPriceRow(String label, double amount, {bool isFree = false}) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(label, style: const TextStyle(color: Colors.black54, fontSize: 15)),
//         Text(
//           isFree ? "Free" : "₹ ${NumberFormat('#,##0').format(amount)}",
//           style: const TextStyle(color: Colors.black87, fontSize: 15, fontWeight: FontWeight.w500),
//         ),
//       ],
//     );
//   }
// }
// void _showRoomTakenDialog(BuildContext context) {
//   showDialog(
//     context: context,
//     barrierDismissible: false,
//     builder: (ctx) => AlertDialog(
//       title: const Text("Room Unavailable"),
//       content: const Text(
//         "Sorry! This room was just booked by another user.\nPlease select a different room.",
//       ),
//       actions: [
//         TextButton(
//           onPressed: () {
//             Navigator.pop(ctx); // Close Dialog
//             Navigator.pop(context); // Go back to Room List
//             Navigator.pop(context); // Go back to Room Details
//           },
//           child: const Text("OK", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
//         ),
//       ],
//     ),
//   );
// }


import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'booking_confirmed_screen.dart';

class ConfirmPaymentScreen extends StatefulWidget {
  final double roomRent;
  final String paymentMethod;
  final String roomNumber;

  const ConfirmPaymentScreen({
    super.key,
    required this.roomRent,
    required this.paymentMethod,
    required this.roomNumber,
  });

  @override
  State<ConfirmPaymentScreen> createState() => _ConfirmPaymentScreenState();
}

class _ConfirmPaymentScreenState extends State<ConfirmPaymentScreen> {
  // 1. Service Selection State
  bool _includeLaundry = false;
  bool _includeMess = false;

  // 2. Fees
  final double _laundryFee = 3000;
  final double _messFee = 5000;

  @override
  Widget build(BuildContext context) {
    // 3. Calculate Dynamic Total
    double totalAmount = widget.roomRent;
    if (_includeLaundry) totalAmount += _laundryFee;
    if (_includeMess) totalAmount += _messFee;

    final String todayDate = DateFormat('dd-MM-yyyy').format(DateTime.now());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Confirm Payment",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Date Row
                  Row(
                    children: [
                      const Icon(Icons.calendar_today_outlined, size: 18, color: Colors.grey),
                      const SizedBox(width: 8),
                      Text(todayDate, style: const TextStyle(color: Colors.grey, fontSize: 14)),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Amount Header
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                    decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(8)),
                    child: const Text("Select Add-ons (Optional)", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87)),
                  ),
                  const SizedBox(height: 10),

                  // --- 4. OPTIONAL SERVICES (CHECKBOXES) ---
                  _buildServiceCheckbox("Laundry Service", _laundryFee, _includeLaundry, (val) {
                    setState(() => _includeLaundry = val!);
                  }),
                  _buildServiceCheckbox("Mess/Food Subscription", _messFee, _includeMess, (val) {
                    setState(() => _includeMess = val!);
                  }),

                  const SizedBox(height: 20),
                  const Divider(thickness: 1),
                  const SizedBox(height: 10),

                  // Charges Breakdown
                  const Text("Bill Summary", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 12),
                  _buildPriceRow("Room Fee (${widget.roomNumber})", widget.roomRent),

                  if (_includeLaundry)
                    Padding(padding: const EdgeInsets.only(top: 8), child: _buildPriceRow("Laundry Service", _laundryFee)),

                  if (_includeMess)
                    Padding(padding: const EdgeInsets.only(top: 8), child: _buildPriceRow("Mess/Food Subscription", _messFee)),

                  const SizedBox(height: 8),
                  _buildPriceRow("WiFi Support", 0, isFree: true),

                  const SizedBox(height: 20),
                  const Divider(thickness: 1),
                  const SizedBox(height: 10),

                  // Total Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Total Payable", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text(
                        "₹ ${NumberFormat('#,##0').format(totalAmount)}",
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // Payment Details
                  const Text("Payment Details:", style: TextStyle(color: Colors.grey, fontSize: 13)),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Reference No. :", style: TextStyle(color: Colors.grey, fontSize: 12)),
                          const Text("pay_QebPFUkvfn1w6q", style: TextStyle(color: Colors.grey, fontSize: 12)),
                          const SizedBox(height: 4),
                          Text("Reference Date : $todayDate", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(widget.paymentMethod, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                          const Text("(Razor Pay)", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Bottom Buttons
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () async {
                      // --- BOOKING LOGIC ---
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Verifying Room Availability..."), duration: Duration(seconds: 1)));

                      final user = FirebaseAuth.instance.currentUser;
                      if (user == null) return;

                      try {
                        // 1. Get Room Data
                        var roomCheck = await FirebaseFirestore.instance
                            .collection('rooms')
                            .where('roomNumber', isEqualTo: widget.roomNumber)
                            .limit(1)
                            .get();

                        if (roomCheck.docs.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Error: Room not found!")));
                          return;
                        }

                        var roomDoc = roomCheck.docs.first;
                        var roomData = roomDoc.data();

                        // 2. Check Capacity logic
                        int capacity = int.tryParse(roomData['roomCapacity']?.toString() ?? '1') ?? 1;
                        var existingBookings = await FirebaseFirestore.instance
                            .collection('bookings')
                            .where('roomNumber', isEqualTo: widget.roomNumber)
                            .where('status', isEqualTo: 'confirmed')
                            .get();

                        int currentCount = existingBookings.docs.length;

                        if (currentCount >= capacity) {
                          _showRoomTakenDialog(context);
                          return;
                        }

                        // 3. Save Booking (With Add-on info)
                        DocumentReference ref = await FirebaseFirestore.instance.collection('bookings').add({
                          'roomNumber': widget.roomNumber,
                          'checkInDate': FieldValue.serverTimestamp(),
                          'totalAmount': totalAmount,
                          'paymentMethod': widget.paymentMethod,
                          'status': 'confirmed',
                          'userId': user.uid,
                          'includesLaundry': _includeLaundry, // Save choices
                          'includesMess': _includeMess,
                        });

                        // 4. Update Room Status if full
                        if (currentCount + 1 >= capacity) {
                          await roomDoc.reference.update({'status': 'full'});
                        }

                        // 5. Update User Profile
                        await FirebaseFirestore.instance.collection('users').doc(user.uid).update({
                          'roomNumber': widget.roomNumber,
                          'roomBlock': 'A',
                        });

                        // 6. Navigation
                        if (context.mounted) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => BookingConfirmedScreen(bookingId: ref.id)),
                          );
                        }
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Booking Failed: $e"), backgroundColor: Colors.red));
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: Text("Pay ₹${NumberFormat('#,##0').format(totalAmount)}", style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE0E6E4),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      elevation: 0,
                    ),
                    child: const Text("Change Payment Method", style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildServiceCheckbox(String title, double price, bool value, Function(bool?) onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        border: Border.all(color: value ? Colors.black : Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
        color: value ? Colors.black.withOpacity(0.03) : Colors.white,
      ),
      child: CheckboxListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
        subtitle: Text("+ ₹${NumberFormat('#,##0').format(price)}", style: const TextStyle(color: Colors.grey, fontSize: 12)),
        value: value,
        onChanged: onChanged,
        activeColor: Colors.black,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
        dense: true,
      ),
    );
  }

  Widget _buildPriceRow(String label, double amount, {bool isFree = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.black54, fontSize: 15)),
        Text(
          isFree ? "Free" : "₹ ${NumberFormat('#,##0').format(amount)}",
          style: const TextStyle(color: Colors.black87, fontSize: 15, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  void _showRoomTakenDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: const Text("Room Unavailable"),
        content: const Text("Sorry! This room was just booked by another user.\nPlease select a different room."),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text("OK", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}