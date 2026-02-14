import 'package:flutter/material.dart';
import 'tenant_profile_page.dart';
import 'room_management_page.dart'; // Ensure this file exists for room availability

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryNavy = Color(0xFF1A237E);
    const Color backgroundGrey = Color(0xFFF5F5F5);

    return Scaffold(
      backgroundColor: backgroundGrey,
      appBar: AppBar(
        backgroundColor: primaryNavy,
        title: const Text("Property Dashboard", style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.add, color: Colors.white))
        ],
      ),
      body: Column(
        children: [
          // Summary Cards Section
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                // Unpaid Card - Can be linked to a filtered list later
                _buildSummaryCard(
                  "TENANT UNPAID", 
                  "3 Tenants", 
                  Colors.red[100]!, 
                  Colors.red,
                  onTap: () {
                    // Navigate to unpaid list if needed
                  },
                ),
                const SizedBox(width: 12),
                
                // Room Availability Card - Updated with Navigation logic
                _buildSummaryCard(
                  "ROOM AVAILABILITY", 
                  "Available: 5", 
                  Colors.green[100]!, 
                  Colors.green,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>  RoomManagementPage()),
                    );
                  },
                ),
              ],
            ),
          ),
          
          // Search Bar
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search tenant name...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
          ),

          // Tenant List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: 3,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const TenantProfilePage()),
                      );
                    },
                    leading: const CircleAvatar(
                      backgroundColor: primaryNavy,
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                    title: const Text("John Smith", style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: const Text("Room 101 • Due in 3 days"),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.orange[50],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text("3 days left", style: TextStyle(color: Colors.orange)),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Updated helper method to accept a VoidCallback (onTap)
  Widget _buildSummaryCard(String title, String value, Color bgColor, Color textColor, {VoidCallback? onTap}) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: textColor.withOpacity(0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: textColor)),
              const SizedBox(height: 4),
              Text(value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: textColor)),
            ],
          ),
        ),
      ),
    );
  }
}