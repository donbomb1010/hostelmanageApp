import 'package:flutter/material.dart';

class HostelFacilitiesScreen extends StatelessWidget {
  const HostelFacilitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB), // Light grey background
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Hostel Facilities",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 1. High-Speed Wi-Fi (Full Width Card)
            _buildFullWidthCard(
              title: "High-Speed Wi-Fi",
              description: "Unlimited high-speed internet access across all floors and common areas.",
              icon: Icons.wifi,
              iconColor: Colors.blue,
              iconBgColor: Colors.blue.shade50,
              badgeText: "Open 24/7",
              badgeColor: Colors.blue,
              badgeTextColor: Colors.white,
              //actionLabel: "Report Issue",
              actionColor: Colors.blue.shade700,
              actionBgColor: Colors.white,
            ),

            const SizedBox(height: 16),

            // 2. Grid Section (Row 1)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _buildGridCard(
                    title: "Hygienic Mess",
                    description: "Healthy breakfast, lunch & dinner.",
                    icon: Icons.restaurant,
                    iconColor: Colors.orange,
                    iconBgColor: Colors.orange.shade50,
                    badgeText: "Food",
                    badgeColor: Colors.green.shade50,
                    badgeTextColor: Colors.green,
                    //actionLabel: "Report Issue",
                    actionColor: Colors.orange,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildGridCard(
                    title: "Gymnasium",
                    description: "Modern equipment. 6 AM - 9 PM.",
                    icon: Icons.fitness_center,
                    iconColor: Colors.purple,
                    iconBgColor: Colors.purple.shade50,
                    badgeText: "24/7",
                    badgeColor: Colors.green.shade50,
                    badgeTextColor: Colors.green,
                    //actionLabel: "Report Issue",
                    actionColor: Colors.purple,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // 3. Grid Section (Row 2)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _buildGridCard(
                    title: "Laundry",
                    description: "Washing & ironing services available.",
                    icon: Icons.local_laundry_service,
                    iconColor: Colors.teal,
                    iconBgColor: Colors.teal.shade50,
                    badgeText: "Open",
                    badgeColor: Colors.green.shade50,
                    badgeTextColor: Colors.green,
                    //actionLabel: "Report Issue",
                    actionColor: Colors.teal,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildGridCard(
                    title: "Study Library",
                    description: "Dedicated silence zone for study.",
                    icon: Icons.menu_book,
                    iconColor: Colors.amber,
                    iconBgColor: Colors.amber.shade50,
                    badgeText: "24/7",
                    badgeColor: Colors.green.shade50,
                    badgeTextColor: Colors.green,
                    //actionLabel: "Report Issue",
                    actionColor: Colors.amber.shade700,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // 4. Recreation Room (Small Full Width)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: Colors.grey.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.pink.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.sports_esports, color: Colors.pink, size: 24),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text("Recreation Room", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(height: 4),
                        Text(
                          "TV, Table Tennis, Carrom & Board Games.",
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  //const Icon(Icons.error_outline, color: Colors.grey),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // 5. Footer Info
            _buildFooterItem(Icons.security, "24/7 CCTV & Security Guards"),
            const SizedBox(height: 8),
            _buildFooterItem(Icons.bolt, "24x7 Power Backup Generator"),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildFullWidthCard({
    required String title,
    required String description,
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
    required String badgeText,
    required Color badgeColor,
    required Color badgeTextColor,
    //required String actionLabel,
    required Color actionColor,
    required Color actionBgColor,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        children: [
          // Header Part with Badge
          Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: iconBgColor,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(icon, color: iconColor, size: 30),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 60.0), // Space for badge
                            child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          ),
                          const SizedBox(height: 8),
                          Text(description, style: const TextStyle(color: Colors.grey, fontSize: 13, height: 1.4)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: badgeColor,
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(20),
                      bottomLeft: Radius.circular(12),
                    ),
                  ),
                  child: Text(
                    badgeText,
                    style: TextStyle(color: badgeTextColor, fontSize: 11, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),

          // Action Button Area
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: actionBgColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    //Icon(Icons.warning_amber_rounded, size: 16, color: actionColor),
                    const SizedBox(width: 6),
                    //Text( style: TextStyle(color: actionColor, fontWeight: FontWeight.bold, fontSize: 12)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGridCard({
    required String title,
    required String description,
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
    required String badgeText,
    required Color badgeColor,
    required Color badgeTextColor,
//required String actionLabel,
    required Color actionColor,
  }) {
    return Container(
      height: 160, // Fixed height to make grid uniform
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 24),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: badgeColor,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  badgeText,
                  style: TextStyle(color: badgeTextColor, fontSize: 10, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(description, style: const TextStyle(color: Colors.grey, fontSize: 12, height: 1.3), maxLines: 3, overflow: TextOverflow.ellipsis),
          const Spacer(),
          //Text(actionLabel, style: TextStyle(color: actionColor, fontWeight: FontWeight.bold, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildFooterItem(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey.shade700),
          const SizedBox(width: 12),
          Text(text, style: TextStyle(color: Colors.grey.shade700, fontSize: 13, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}