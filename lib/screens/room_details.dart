import 'package:flutter/material.dart';

class RoomDetailsPage extends StatelessWidget {
  final String roomNumber;
  final List<String> occupants;

  const RoomDetailsPage({
    super.key,
    required this.roomNumber,
    required this.occupants,
  });

  @override
  Widget build(BuildContext context) {
    const Color primaryNavy = Color(0xFF1A237E);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: primaryNavy,
        title: Text("Room $roomNumber Details", style: const TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("CURRENT OCCUPANTS", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
            const SizedBox(height: 16),
            ...occupants.map((name) => Card(
              child: ListTile(
                leading: const CircleAvatar(backgroundColor: primaryNavy, child: Icon(Icons.person, color: Colors.white)),
                title: Text(name),
              ),
            )),
          ],
        ),
      ),
    );
  }
}