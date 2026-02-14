import 'package:flutter/material.dart';

class RoomDetailsPage extends StatelessWidget {
  final String roomNumber;
  final int totalBeds;
  final List<String> occupants; // List of names currently in the room

  const RoomDetailsPage({
    super.key, 
    required this.roomNumber, 
    this.totalBeds = 4,
    this.occupants = const ["John Smith", "Robert Johnson"]
  });

  @override
  Widget build(BuildContext context) {
    const Color primaryNavy = Color(0xFF1A237E);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Room $roomNumber Details", style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Visual Bed Layout
            const Text("BED OCCUPANCY", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
              ),
              itemCount: totalBeds,
              itemBuilder: (context, index) {
                bool isOccupied = index < occupants.length;
                return Container(
                  decoration: BoxDecoration(
                    color: isOccupied ? primaryNavy : Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: isOccupied ? primaryNavy : Colors.grey[300]!),
                  ),
                  child: Icon(
                    Icons.king_bed, 
                    color: isOccupied ? Colors.white : Colors.grey[300]
                  ),
                );
              },
            ),
            const SizedBox(height: 32),

            // Room Info Card
            _sectionHeader("ROOM INFO"),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    _infoTile("Capacity", "$totalBeds Sharing"),
                    const Divider(),
                    _infoTile("Floor", "1st Floor"),
                    const Divider(),
                    _infoTile("Amenities", "AC, Attached Bathroom"),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Occupants List
            _sectionHeader("CURRENT TENANTS"),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: occupants.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    leading: const CircleAvatar(backgroundColor: primaryNavy, child: Icon(Icons.person, color: Colors.white, size: 20)),
                    title: Text(occupants[index], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                    onTap: () {
                      // Navigate to Tenant Profile
                    },
                  ),
                );
              },
            ),

            // Action Button for vacant spots
            if (occupants.length < totalBeds)
              Padding(
                padding: const EdgeInsets.only(top: 16.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () {
                      // Navigate to Add Tenant Page
                    },
                    icon: const Icon(Icons.person_add, color: Colors.white),
                    label: const Text("Assign New Tenant", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.grey)),
    );
  }

  Widget _infoTile(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}