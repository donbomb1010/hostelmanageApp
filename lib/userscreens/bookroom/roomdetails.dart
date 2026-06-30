// import 'package:flutter/material.dart';
// import 'package:hostelmanage/userscreens/bookroom/paymentmethodscreen.dart'; // Ensure correct path
//
// class RoomDetailsScreen extends StatelessWidget {
//   final Map<String, dynamic> roomData;
//
//   const RoomDetailsScreen({super.key, required this.roomData});
//
//   @override
//   Widget build(BuildContext context) {
//     // 1. Extract Data
//     final String roomNo = roomData['roomNumber'] ?? '-'; // We need this variable
//     final String floor = roomData['floor']?.toString() ?? '-';
//     final String size = roomData['roomSize']?.toString() ?? '-';
//     final String capacity = roomData['roomCapacity']?.toString() ?? '-';
//
//     // Parse Rent
//     final String rentString = roomData['rent']?.toString() ?? '0';
//     final double rentAmount = double.tryParse(rentString) ?? 0.0;
//
//     final String description = roomData['remarks'] ?? 'No description available.';
//     final List<dynamic> amenities = roomData['amenities'] ?? [];
//
//     // Status Logic
//     final String status = roomData['status'] ?? 'available';
//     final String occupancyText = status == 'full' ? "$capacity/$capacity occupied" : "0/$capacity occupied";
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.black,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: const Text("Room Details", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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
//                   // Header
//                   Text("Room $roomNo", style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
//                   const SizedBox(height: 4),
//                   Text("Floor $floor", style: const TextStyle(fontSize: 16, color: Colors.grey)),
//
//                   const SizedBox(height: 24),
//
//                   // Info Row
//                   Row(
//                     children: [
//                       _buildInfoBox("Size", "$size sq ft"),
//                       Container(width: 1, height: 50, color: Colors.grey.shade300),
//                       _buildInfoBox("Capacity", occupancyText),
//                     ],
//                   ),
//                   const Divider(height: 40),
//
//                   // Amenities
//                   const Text("Amenities", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//                   const SizedBox(height: 12),
//                   if (amenities.isEmpty)
//                     const Text("No specific amenities.", style: TextStyle(color: Colors.grey))
//                   else
//                     Wrap(
//                       spacing: 10, runSpacing: 10,
//                       children: amenities.map((a) => _buildAmenityChip(a.toString())).toList(),
//                     ),
//
//                   const SizedBox(height: 24),
//
//                   // Price Bar
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF757575),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         const Text("Price per Month", style: TextStyle(color: Colors.white70, fontSize: 14)),
//                         Text("₹$rentString/mo", style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
//                       ],
//                     ),
//                   ),
//
//                   const SizedBox(height: 24),
//
//                   // Description
//                   const Text("Description", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//                   const SizedBox(height: 8),
//                   Text(description, style: const TextStyle(color: Colors.grey, fontSize: 14, height: 1.5)),
//                 ],
//               ),
//             ),
//           ),
//
//           // 2. BOTTOM BOOKING BUTTON (FIXED HERE)
//           Padding(
//             padding: const EdgeInsets.all(20.0),
//             child: SizedBox(
//               width: double.infinity,
//               height: 55,
//               child: ElevatedButton(
//                 onPressed: () {
//                   // PASS BOTH AMOUNT AND ROOM NUMBER
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => PaymentMethodScreen(
//                         amount: rentAmount,  // Pass Rent
//                         roomNumber: roomNo,  // <--- ADDED THIS TO FIX ERROR
//                       ),
//                     ),
//                   );
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.black,
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//                 ),
//                 child: const Text("Booking", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // --- Helper Widgets ---
//   Widget _buildInfoBox(String title, String value) {
//     return Expanded(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(title, style: const TextStyle(color: Colors.grey, fontSize: 13)),
//           const SizedBox(height: 6),
//           Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildAmenityChip(String label) {
//     IconData icon = Icons.check_circle_outline;
//     // (You can add your icon switch case here if you want)
//
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//       decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(20)),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, size: 16, color: Colors.black54),
//           const SizedBox(width: 8),
//           Text(label, style: const TextStyle(fontSize: 13, color: Colors.black87)),
//         ],
//       ),
//     );
//   }
// }

//}


import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:hostelmanage/userscreens/bookroom/paymentmethodscreen.dart';

// 1. Changed to StatefulWidget
class RoomDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> roomData;

  const RoomDetailsScreen({super.key, required this.roomData});

  @override
  State<RoomDetailsScreen> createState() => _RoomDetailsScreenState();
}

class _RoomDetailsScreenState extends State<RoomDetailsScreen> {
  // 2. State variable for Checkbox
  bool _isRulesAgreed = false;

  @override
  Widget build(BuildContext context) {
    // Extract Data using 'widget.roomData'
    final String roomNo = widget.roomData['roomNumber'] ?? '-';
    final String floor = widget.roomData['floor']?.toString() ?? '-';
    final String size = widget.roomData['roomSize']?.toString() ?? '-';

    // Safety Conversions
    final int capacity = int.tryParse(widget.roomData['roomCapacity']?.toString() ?? '1') ?? 1;
    final String rentString = widget.roomData['rent']?.toString() ?? '0';
    final double rentAmount = double.tryParse(rentString) ?? 0.0;

    // Amenities List
    final List<dynamic> rawAmenities = widget.roomData['amenities'] ?? [];
    List<String> amenities = rawAmenities.map((e) => e.toString()).toList();

    // Static Rules
    final List<String> hostelRules = [
      "Silent hours are from 10:00 PM to 6:00 AM.",
      "Keep your room and surroundings clean.",
      "Smoking and alcohol are strictly prohibited.",
      "Switch off lights and fans when leaving the room.",
      "Visitors are allowed only in common areas.",
      "Damage to property will be fined."
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Room Details", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('bookings')
              .where('roomNumber', isEqualTo: roomNo)
              .where('status', isEqualTo: 'confirmed')
              .snapshots(),
          builder: (context, snapshot) {

            int currentBookings = 0;
            if (snapshot.hasData) {
              currentBookings = snapshot.data!.docs.length;
            }

            bool isAvailable = currentBookings < capacity;
            String occupancyText = "$currentBookings/$capacity occupied";

            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header
                        Text("Room $roomNo", style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text("Floor $floor", style: const TextStyle(fontSize: 16, color: Colors.grey)),

                        const SizedBox(height: 24),

                        // Info Row
                        Row(
                          children: [
                            _buildInfoBox("Size", "$size sq ft"),
                            _buildInfoBox("Capacity", occupancyText),
                          ],
                        ),
                        const Divider(height: 40),

                        // Amenities
                        const Text("Amenities", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),

                        if (amenities.isEmpty)
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(8)),
                            child: const Text("No specific amenities listed.", style: TextStyle(color: Colors.grey)),
                          )
                        else
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: amenities.map((amenity) {
                              return _buildAmenityChip(amenity);
                            }).toList(),
                          ),

                        const SizedBox(height: 24),

                        // Price Bar
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                          decoration: BoxDecoration(
                            color: const Color(0xFF757575),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text("Price per Month", style: TextStyle(color: Colors.white70, fontSize: 14)),
                              Text("₹$rentString/mo", style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Rules Title
                        const Text("Hostel Rules", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),

                        // Rules List
                        ...hostelRules.map((rule) => Padding(
                          padding: const EdgeInsets.only(bottom: 10.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(top: 6.0),
                                child: Icon(Icons.circle, size: 6, color: Colors.grey),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  rule,
                                  style: const TextStyle(color: Colors.black87, fontSize: 14, height: 1.4),
                                ),
                              ),
                            ],
                          ),
                        )).toList(),

                        const SizedBox(height: 20),
                        const Divider(),

                        // --- 3. CHECKBOX FOR RULES ---
                        InkWell(
                          onTap: () {
                            setState(() {
                              _isRulesAgreed = !_isRulesAgreed;
                            });
                          },
                          child: Row(
                            children: [
                              Checkbox(
                                value: _isRulesAgreed,
                                activeColor: Colors.black,
                                onChanged: (value) {
                                  setState(() {
                                    _isRulesAgreed = value!;
                                  });
                                },
                              ),
                              const Expanded(
                                child: Text(
                                  "I have read and agree to the Hostel Rules.",
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),

                // Bottom Button
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: isAvailable
                          ? () {
                        // --- 4. VALIDATION LOGIC ---
                        if (!_isRulesAgreed) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Please read rules and check the box to proceed!"),
                              backgroundColor: Colors.red,
                              duration: Duration(seconds: 2),
                            ),
                          );
                          return; // Stop execution here
                        }

                        // Proceed to Payment
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PaymentMethodScreen(
                              amount: rentAmount,
                              roomNumber: roomNo,
                            ),
                          ),
                        );
                      }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isAvailable ? Colors.black : Colors.grey,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                      child: Text(
                          isAvailable ? "Booking" : "Room Full",
                          style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)
                      ),
                    ),
                  ),
                ),
              ],
            );
          }
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildInfoBox(String title, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          const SizedBox(height: 6),
          Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildAmenityChip(String label) {
    IconData icon;
    String text = label.trim();

    switch (text.toLowerCase()) {
      case 'wifi':
      case 'wi-fi': icon = Icons.wifi; break;
      case 'ac': icon = Icons.ac_unit; break;
      case 'tv': icon = Icons.tv; break;
      case 'study table': icon = Icons.menu_book; break;
      case 'wardrobe': icon = Icons.door_sliding_outlined; break;
      case 'attached bathroom': icon = Icons.bathtub_outlined; break;
      case 'balcony': icon = Icons.balcony; break;
      default: icon = Icons.check_circle_outline;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4, offset: const Offset(0, 2))
          ]
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.black87),
          const SizedBox(width: 8),
          Text(text, style: const TextStyle(fontSize: 13, color: Colors.black87, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}