import 'package:flutter/material.dart';
import 'add_room_page.dart'; // - Import the new page
import 'room_details.dart';   // - Import the details page

class RoomManagementPage extends StatelessWidget {
  const RoomManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    const Color totalConsumingBlue = Color(0xFF3F51B5);
    const Color totalCapacityGreen = Color(0xFF4CAF50);
    const Color totalSpaceGrey = Color(0xFFBDBDBD);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Room Management", 
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle, color: totalConsumingBlue, size: 30),
            // CHANGE 1: Added Navigation to AddRoomPage
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddRoomPage()),
              );
            }, 
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  _buildSummaryTopCard("TOTAL CAPACITY", "40", totalCapacityGreen),
                  const SizedBox(width: 8),
                  _buildSummaryTopCard("TOTAL CONSUMING", "32", totalConsumingBlue),
                  const SizedBox(width: 8),
                  _buildSummaryTopCard("TOTAL SPACE", "8", totalSpaceGrey),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text("MANAGE ROOMS", 
                style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 12)),
            ),
            _buildRoomSection(context, "4-Sharing Capacity", 5),
            _buildRoomSection(context, "2-Sharing Capacity", 3),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryTopCard(String title, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(title, textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(value, 
              style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildRoomSection(BuildContext context, String sectionTitle, int freeBeds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(sectionTitle, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text("Free Beds: $freeBeds", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
              const Icon(Icons.edit_note, color: Colors.grey),
            ],
          ),
        ),
        GridView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.5,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemCount: 4,
          itemBuilder: (context, index) {
            return _buildRoomCard(context, "Room ${101 + index}", 4, index + 1);
          },
        ),
      ],
    );
  }

  Widget _buildRoomCard(BuildContext context, String roomNum, int capacity, int occupied) {
    return InkWell(
      // CHANGE 2: Added Navigation to RoomDetailsPage
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => RoomDetailsPage(
              roomNumber: roomNum,
              occupants: const ["John Smith", "Robert Johnson"], // Placeholder data
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(roomNum, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text("$capacity Sharing", style: const TextStyle(color: Colors.grey, fontSize: 10)),
            Row(
              children: List.generate(capacity, (index) {
                return Container(
                  margin: const EdgeInsets.only(right: 2),
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: index < occupied ? const Color(0xFF1A237E) : Colors.lightBlue[100],
                    borderRadius: BorderRadius.circular(2),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}