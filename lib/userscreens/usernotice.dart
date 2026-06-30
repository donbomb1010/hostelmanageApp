// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// class NoticeBoardScreen extends StatefulWidget {
//   const NoticeBoardScreen({super.key});
//
//   @override
//   State<NoticeBoardScreen> createState() => _NoticeBoardScreenState();
// }
//
// class _NoticeBoardScreenState extends State<NoticeBoardScreen> {
//   String _selectedCategory = 'All';
//
//   final List<Map<String, dynamic>> _allNotices = [
//     {
//       'title': 'Mandatory Fire Drill',
//       'description':
//       'All residents must participate in the drill this Friday at 10:00 AM. Assemble at...',
//       'date': 'Oct 26 • 2 days ago',
//       'tag': 'URGENT',
//       'color': const Color(0xFFFF5A5F),
//       'icon': Icons.fire_extinguisher,
//       'iconBgColor': const Color(0xFFFFEBEE),
//       'tagColor': const Color(0xFFFFEBEE),
//       'tagTextColor': const Color(0xFFFF5A5F),
//       'category': 'Urgent',
//     },
//     {
//       'title': 'Diwali Celebration',
//       'description':
//       'Join us for a fun-filled Diwali celebration this Saturday in the main...',
//       'date': 'Oct 25 • 3 days ago',
//       'tag': 'EVENT',
//       'color': const Color(0xFF9C27B0),
//       'icon': Icons.celebration,
//       'iconBgColor': const Color(0xFFF3E5F5),
//       'tagColor': const Color(0xFFF3E5F5),
//       'tagTextColor': const Color(0xFF9C27B0),
//       'category': 'Events',
//     },
//     {
//       'title': 'Water Disruption',
//       'description':
//       'Temporary disruption in water supply on Tuesday, Oct 31st (2 PM - 5 PM).',
//       'date': 'Oct 24 • 4 days ago',
//       'tag': 'INFO',
//       'color': const Color(0xFF2196F3),
//       'icon': Icons.water_drop,
//       'iconBgColor': const Color(0xFFE3F2FD),
//       'tagColor': const Color(0xFFE3F2FD),
//       'tagTextColor': const Color(0xFF2196F3),
//       'category': 'Maintenance',
//     },
//     {
//       'title': 'Library Hours Extended',
//       'description':
//       'Library will remain open until midnight starting next week for exams.',
//       'date': 'Oct 22',
//       'tag': 'NEWS',
//       'color': const Color(0xFF4CAF50),
//       'icon': Icons.menu_book,
//       'iconBgColor': const Color(0xFFE8F5E9),
//       'tagColor': const Color(0xFFE8F5E9),
//       'tagTextColor': const Color(0xFF4CAF50),
//       'category': 'News',
//     },
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F6F8), // Light gray background
//       body: Column(
//         children: [
//           _buildHeader(),
//           Expanded(
//             child: SingleChildScrollView(
//               physics: const BouncingScrollPhysics(),
//               child: Column(
//                 children: [
//                   const SizedBox(height: 20),
//                   _buildTabs(),
//                   const SizedBox(height: 20),
//                   _buildNoticeList(),
//                   const SizedBox(height: 20),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildHeader() {
//     return Container(
//       padding: const EdgeInsets.only(top: 40, left: 20, right: 20, bottom: 20),
//       decoration: const BoxDecoration(
//         color: Colors.black,
//         borderRadius: BorderRadius.only(
//           bottomLeft: Radius.circular(30),
//           bottomRight: Radius.circular(30),
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
//               Container(
//                 width: 40,
//                 height: 40,
//                 decoration: BoxDecoration(
//                   color: const Color(0xFF1F222A),
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: const Icon(Icons.tune, color: Colors.white, size: 20), // Filter icon
//               ),
//             ],
//           ),
//           const SizedBox(height: 10),
//           Text(
//             'Notice Board',
//             style: GoogleFonts.poppins(
//               color: Colors.white,
//               fontSize: 28,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           Text(
//             'Updates & Announcements',
//             style: GoogleFonts.poppins(
//               color: Colors.grey[400],
//               fontSize: 14,
//             ),
//           ),
//           const SizedBox(height: 15),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 15),
//             height: 50,
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(25),
//             ),
//             child: Row(
//               children: [
//                 const Icon(Icons.search, color: Colors.grey),
//                 const SizedBox(width: 10),
//                 Expanded(
//                   child: TextField(
//                     decoration: InputDecoration(
//                       hintText: 'Search notices...',
//                       hintStyle: GoogleFonts.poppins(color: Colors.grey),
//                       border: InputBorder.none,
//                     ),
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
//   Widget _buildTabs() {
//     final tabs = ['All', 'Urgent', 'Events', 'Maintenance'];
//     return SizedBox(
//       height: 40,
//       child: ListView.separated(
//         padding: const EdgeInsets.symmetric(horizontal: 20),
//         scrollDirection: Axis.horizontal,
//         itemCount: tabs.length,
//         separatorBuilder: (context, index) => const SizedBox(width: 10),
//         itemBuilder: (context, index) {
//           final category = tabs[index];
//           final isSelected = category == _selectedCategory;
//           return GestureDetector(
//             onTap: () {
//               setState(() {
//                 _selectedCategory = category;
//               });
//             },
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
//               decoration: BoxDecoration(
//                 color: isSelected ? Colors.black : Colors.white,
//                 borderRadius: BorderRadius.circular(20),
//                 border: isSelected ? null : Border.all(color: Colors.grey.shade300),
//               ),
//               child: Center(
//                 child: Text(
//                   category,
//                   style: GoogleFonts.poppins(
//                     color: isSelected ? Colors.white : Colors.grey[700],
//                     fontWeight: FontWeight.w500,
//                     fontSize: 14,
//                   ),
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildNoticeList() {
//     final filteredNotices = _selectedCategory == 'All'
//         ? _allNotices
//         : _allNotices.where((notice) => notice['category'] == _selectedCategory).toList();
//
//     return ListView.separated(
//       padding: const EdgeInsets.symmetric(horizontal: 20),
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       itemCount: filteredNotices.length,
//       separatorBuilder: (context, index) => const SizedBox(height: 15),
//       itemBuilder: (context, index) {
//         final notice = filteredNotices[index];
//         return NoticeItem(
//           title: notice['title'],
//           description: notice['description'],
//           date: notice['date'],
//           tag: notice['tag'],
//           color: notice['color'],
//           icon: notice['icon'],
//           iconBgColor: notice['iconBgColor'],
//           tagColor: notice['tagColor'],
//           tagTextColor: notice['tagTextColor'],
//         );
//       },
//     );
//   }
// }
//
// class NoticeItem extends StatelessWidget {
//   final String title;
//   final String description;
//   final String date;
//   final String tag;
//   final Color color;
//   final IconData icon;
//   final Color iconBgColor;
//   final Color tagColor;
//   final Color tagTextColor;
//
//   const NoticeItem({
//     super.key,
//     required this.title,
//     required this.description,
//     required this.date,
//     required this.tag,
//     required this.color,
//     required this.icon,
//     required this.iconBgColor,
//     required this.tagColor,
//     required this.tagTextColor,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withAlpha(13), // approx 0.05 * 255 = 12.75
//             blurRadius: 10,
//             offset: const Offset(0, 5),
//           ),
//         ],
//       ),
//       child: IntrinsicHeight(
//         child: Row(
//           children: [
//             // Colored strip on the left
//             Container(
//               width: 4,
//               decoration: BoxDecoration(
//                 color: color,
//                 borderRadius: const BorderRadius.only(
//                   topLeft: Radius.circular(16),
//                   bottomLeft: Radius.circular(16),
//                 ),
//               ),
//             ),
//             Expanded(
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Icon
//                     Container(
//                       width: 48,
//                       height: 48,
//                       decoration: BoxDecoration(
//                         color: iconBgColor,
//                         borderRadius: BorderRadius.circular(24),
//                       ),
//                       child: Icon(icon, color: color, size: 24),
//                     ),
//                     const SizedBox(width: 16),
//                     // Content
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Expanded(
//                                 child: Text(
//                                   title,
//                                   style: GoogleFonts.poppins(
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 16,
//                                     color: Colors.black,
//                                   ),
//                                   maxLines: 1,
//                                   overflow: TextOverflow.ellipsis,
//                                 ),
//                               ),
//                               Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 8,
//                                   vertical: 4,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: tagColor,
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: Text(
//                                   tag,
//                                   style: GoogleFonts.poppins(
//                                     color: tagTextColor,
//                                     fontSize: 10,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                           const SizedBox(height: 8),
//                           Text(
//                             description,
//                             style: GoogleFonts.poppins(
//                               color: Colors.grey[600],
//                               fontSize: 12, // Adjusted font size
//                               height: 1.5,
//                             ),
//                             maxLines: 2,
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                           const SizedBox(height: 12),
//                           Row(
//                             children: [
//                               Icon(
//                                 Icons.access_time,
//                                 size: 14,
//                                 color: Colors.grey[400],
//                               ),
//                               const SizedBox(width: 4),
//                               Text(
//                                 date,
//                                 style: GoogleFonts.poppins(
//                                   color: Colors.grey[400],
//                                   fontSize: 12,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

import 'notice_detailsscreen.dart';

class NoticeBoardScreen extends StatefulWidget {
  const NoticeBoardScreen({super.key});

  @override
  State<NoticeBoardScreen> createState() => _NoticeBoardScreenState();
}

class _NoticeBoardScreenState extends State<NoticeBoardScreen> {
  String _selectedCategory = 'All';
  String _searchQuery = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: _buildNoticeStream(),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.only(top: 50, left: 20, right: 20, bottom: 25),
      decoration: const BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                onPressed: () => Navigator.pop(context),
              ),
              // Optional: Add Notice Button (Visible only to admin logic can be added here)
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Notice Board',
            style: GoogleFonts.poppins(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
          ),
          Text(
            'Updates & Announcements',
            style: GoogleFonts.poppins(color: Colors.grey[400], fontSize: 14),
          ),
          const SizedBox(height: 20),

          // Search Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
            ),
            child: Row(
              children: [
                const Icon(Icons.search, color: Colors.grey),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value.toLowerCase();
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'Search notices...',
                      hintStyle: GoogleFonts.poppins(color: Colors.grey),
                      border: InputBorder.none,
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

  Widget _buildTabs() {
    final tabs = ['All', 'Urgent', 'Events', 'Maintenance', 'News'];
    return SizedBox(
      height: 40,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemCount: tabs.length,
        separatorBuilder: (context, index) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final category = tabs[index];
          final isSelected = category == _selectedCategory;
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategory = category;
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? Colors.black : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: isSelected ? null : Border.all(color: Colors.grey.shade300),
              ),
              child: Center(
                child: Text(
                  category,
                  style: GoogleFonts.poppins(
                    color: isSelected ? Colors.white : Colors.grey[700],
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // --- STREAM BUILDER ---
  Widget _buildNoticeStream() {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('notices').orderBy('timestamp', descending: true).snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(color: Colors.black));
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Center(child: Text("No notices yet.", style: GoogleFonts.poppins(color: Colors.grey)));
        }

        // Client-side Filtering
        var docs = snapshot.data!.docs.where((doc) {
          var data = doc.data() as Map<String, dynamic>;
          bool matchesCategory = _selectedCategory == 'All' || data['category'] == _selectedCategory;
          bool matchesSearch = _searchQuery.isEmpty ||
              data['title'].toString().toLowerCase().contains(_searchQuery) ||
              data['description'].toString().toLowerCase().contains(_searchQuery);
          return matchesCategory && matchesSearch;
        }).toList();

        return Column(
          children: [
            const SizedBox(height: 20),
            _buildTabs(),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                physics: const BouncingScrollPhysics(),
                itemCount: docs.length,
                separatorBuilder: (context, index) => const SizedBox(height: 15),
                itemBuilder: (context, index) {
                  var data = docs[index].data() as Map<String, dynamic>;
                  return _buildNoticeItem(data);
                },
              ),
            ),
          ],
        );
      },
    );
  }

  // Widget _buildNoticeItem(Map<String, dynamic> data) {
  //   // Style Logic based on Category
  //   Color color;
  //   IconData icon;
  //   Color iconBg;
  //   Color tagColor;
  //   String tagText;
  //
  //   switch (data['category']) {
  //     case 'Urgent':
  //       color = const Color(0xFFFF5A5F);
  //       icon = Icons.warning_amber_rounded;
  //       iconBg = const Color(0xFFFFEBEE);
  //       tagColor = const Color(0xFFFFEBEE);
  //       tagText = "URGENT";
  //       break;
  //     case 'Events':
  //       color = const Color(0xFF9C27B0);
  //       icon = Icons.celebration;
  //       iconBg = const Color(0xFFF3E5F5);
  //       tagColor = const Color(0xFFF3E5F5);
  //       tagText = "EVENT";
  //       break;
  //     case 'Maintenance':
  //       color = const Color(0xFF2196F3);
  //       icon = Icons.build_circle_outlined;
  //       iconBg = const Color(0xFFE3F2FD);
  //       tagColor = const Color(0xFFE3F2FD);
  //       tagText = "INFO";
  //       break;
  //     default: // News
  //       color = const Color(0xFF4CAF50);
  //       icon = Icons.article_outlined;
  //       iconBg = const Color(0xFFE8F5E9);
  //       tagColor = const Color(0xFFE8F5E9);
  //       tagText = "NEWS";
  //   }
  //
  //   // Date Formatting
  //   Timestamp t = data['timestamp'];
  //   String dateStr = DateFormat('MMM dd • hh:mm a').format(t.toDate());
  //
  //   return Container(
  //     decoration: BoxDecoration(
  //       color: Colors.white,
  //       borderRadius: BorderRadius.circular(16),
  //       boxShadow: [
  //         BoxShadow(
  //           color: Colors.black.withOpacity(0.05),
  //           blurRadius: 10,
  //           offset: const Offset(0, 5),
  //         ),
  //       ],
  //     ),
  //     child: IntrinsicHeight(
  //       child: Row(
  //         children: [
  //           // Colored strip
  //           Container(
  //             width: 4,
  //             decoration: BoxDecoration(
  //               color: color,
  //               borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), bottomLeft: Radius.circular(16)),
  //             ),
  //           ),
  //           Expanded(
  //             child: Padding(
  //               padding: const EdgeInsets.all(16.0),
  //               child: Row(
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   // Icon
  //                   Container(
  //                     width: 48,
  //                     height: 48,
  //                     decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(24)),
  //                     child: Icon(icon, color: color, size: 24),
  //                   ),
  //                   const SizedBox(width: 16),
  //                   // Content
  //                   Expanded(
  //                     child: Column(
  //                       crossAxisAlignment: CrossAxisAlignment.start,
  //                       children: [
  //                         Row(
  //                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                           children: [
  //                             Expanded(
  //                               child: Text(
  //                                 data['title'] ?? "No Title",
  //                                 style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black),
  //                                 maxLines: 1,
  //                                 overflow: TextOverflow.ellipsis,
  //                               ),
  //                             ),
  //                             Container(
  //                               padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
  //                               decoration: BoxDecoration(color: tagColor, borderRadius: BorderRadius.circular(8)),
  //                               child: Text(
  //                                 tagText,
  //                                 style: GoogleFonts.poppins(color: color, fontSize: 10, fontWeight: FontWeight.bold),
  //                               ),
  //                             ),
  //                           ],
  //                         ),
  //                         const SizedBox(height: 8),
  //                         Text(
  //                           data['description'] ?? "",
  //                           style: GoogleFonts.poppins(color: Colors.grey[600], fontSize: 12, height: 1.5),
  //                           maxLines: 3,
  //                           overflow: TextOverflow.ellipsis,
  //                         ),
  //                         const SizedBox(height: 12),
  //                         Row(
  //                           children: [
  //                             Icon(Icons.access_time, size: 14, color: Colors.grey[400]),
  //                             const SizedBox(width: 4),
  //                             Text(dateStr, style: GoogleFonts.poppins(color: Colors.grey[400], fontSize: 12)),
  //                           ],
  //                         ),
  //                       ],
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Widget _buildNoticeItem(Map<String, dynamic> data) {
    // Style Logic based on Category
    Color color;
    IconData icon;
    Color iconBg;
    Color tagColor;
    String tagText;

    switch (data['category']) {
      case 'Urgent':
        color = const Color(0xFFFF5A5F);
        icon = Icons.warning_amber_rounded;
        iconBg = const Color(0xFFFFEBEE);
        tagColor = const Color(0xFFFFEBEE);
        tagText = "URGENT";
        break;
      case 'Events':
        color = const Color(0xFF9C27B0);
        icon = Icons.celebration;
        iconBg = const Color(0xFFF3E5F5);
        tagColor = const Color(0xFFF3E5F5);
        tagText = "EVENT";
        break;
      case 'Maintenance':
        color = const Color(0xFF2196F3);
        icon = Icons.build_circle_outlined;
        iconBg = const Color(0xFFE3F2FD);
        tagColor = const Color(0xFFE3F2FD);
        tagText = "INFO";
        break;
      default: // News
        color = const Color(0xFF4CAF50);
        icon = Icons.article_outlined;
        iconBg = const Color(0xFFE8F5E9);
        tagColor = const Color(0xFFE8F5E9);
        tagText = "NEWS";
    }

    Timestamp t = data['timestamp'];
    String dateStr = DateFormat('MMM dd • hh:mm a').format(t.toDate());

    // --- ADDED GESTURE DETECTOR HERE ---
    return GestureDetector(
      onTap: () {
        // Navigate to Details Screen
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => NoticeDetailScreen(data: data),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: IntrinsicHeight(
          child: Row(
            children: [
              // Colored strip
              Container(
                width: 4,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), bottomLeft: Radius.circular(16)),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Icon
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(24)),
                        child: Icon(icon, color: color, size: 24),
                      ),
                      const SizedBox(width: 16),
                      // Content
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    data['title'] ?? "No Title",
                                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(color: tagColor, borderRadius: BorderRadius.circular(8)),
                                  child: Text(
                                    tagText,
                                    style: GoogleFonts.poppins(color: color, fontSize: 10, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              data['description'] ?? "",
                              style: GoogleFonts.poppins(color: Colors.grey[600], fontSize: 12, height: 1.5),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Icon(Icons.access_time, size: 14, color: Colors.grey[400]),
                                const SizedBox(width: 4),
                                Text(dateStr, style: GoogleFonts.poppins(color: Colors.grey[400], fontSize: 12)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}