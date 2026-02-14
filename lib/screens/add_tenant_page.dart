import 'package:flutter/material.dart';

class AddTenantPage extends StatefulWidget {
  const AddTenantPage({super.key});

  @override
  State<AddTenantPage> createState() => _AddTenantPageState();
}

class _AddTenantPageState extends State<AddTenantPage> {
  String _selectedStatus = 'Student';
  String _selectedRoom = 'Room 101';

  @override
  Widget build(BuildContext context) {
    const Color primaryNavy = Color(0xFF1A237E);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Add New Tenant", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: primaryNavy,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Section: Name/Phone and Profile Photo
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      _buildTextField("Full Name", "Enter name"),
                      const SizedBox(height: 16),
                      _buildTextField("Phone Number", "Enter phone"),
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                _buildProfilePicker(primaryNavy),
              ],
            ),
            const SizedBox(height: 20),

            // Address Dropdown/Field
            const Text("Address", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFF8F9FA),
                borderRadius: BorderRadius.circular(12),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  isExpanded: true,
                  value: "Select Address Type",
                  items: ["Select Address Type", "Permanent", "Temporary"].map((String value) {
                    return DropdownMenuItem<String>(value: value, child: Text(value));
                  }).toList(),
                  onChanged: (_) {},
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Document Upload Grid
            Row(
              children: [
                _buildDocCard("Aadhar Card"),
                const SizedBox(width: 10),
                _buildDocCard("Driving Licence"),
                const SizedBox(width: 10),
                _buildDocCard("Other ID"),
              ],
            ),
            const SizedBox(height: 24),

            // Status Radio Options
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: ['Student', 'Working', 'Other'].map((status) => _buildStatusRadio(status, primaryNavy)).toList(),
            ),
            const SizedBox(height: 24),

            // Room Selection
            const Text("Assigned Room Number", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            _buildRoomDropdown(),

            const SizedBox(height: 40),

            // Add Tenant Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryNavy,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text("Add Tenant", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, String hint) {
    return TextField(
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        filled: true,
        fillColor: const Color(0xFFF8F9FA),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      ),
    );
  }

  Widget _buildProfilePicker(Color color) {
    return Container(
      width: 80, height: 80,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Icon(Icons.camera_alt_outlined, color: Colors.grey[400]),
    );
  }

  Widget _buildDocCard(String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Column(
          children: [
            Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              decoration: BoxDecoration(color: const Color(0xFF1A237E), borderRadius: BorderRadius.circular(8)),
              child: const Text("Upload", style: TextStyle(color: Colors.white, fontSize: 10)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusRadio(String status, Color color) {
    bool isSelected = _selectedStatus == status;
    return GestureDetector(
      onTap: () => setState(() => _selectedStatus = status),
      child: Padding(
        padding: const EdgeInsets.only(right: 16.0),
        child: Row(
          children: [
            Icon(isSelected ? Icons.radio_button_checked : Icons.radio_button_off, size: 20, color: isSelected ? color : Colors.grey),
            const SizedBox(width: 4),
            Text(status),
          ],
        ),
      ),
    );
  }

  Widget _buildRoomDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(color: const Color(0xFFF8F9FA), borderRadius: BorderRadius.circular(12)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: _selectedRoom,
          items: ["Room 101", "Room 102", "Room 201"].map((room) => DropdownMenuItem(value: room, child: Text(room))).toList(),
          onChanged: (val) => setState(() => _selectedRoom = val!),
        ),
      ),
    );
  }
}