import 'package:flutter/material.dart';

class AddRoomPage extends StatefulWidget {
  const AddRoomPage({super.key});

  @override
  State<AddRoomPage> createState() => _AddRoomPageState();
}

class _AddRoomPageState extends State<AddRoomPage> {
  int _selectedCapacity = 1;
  final Set<String> _selectedAmenities = {};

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
        title: const Text("Add New Room", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: primaryNavy,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Standard Text Fields
            _buildTextField("Room Number", "e.g. 101"),
            const SizedBox(height: 16),
            _buildTextField("Room Name", "e.g. Deluxe Suite"),
            const SizedBox(height: 16),
            _buildTextField("Floor Name", "e.g. First Floor"),
            const SizedBox(height: 16),
            _buildTextField("Block Name", "e.g. Block A"),
            
            const SizedBox(height: 32),
            
            // Room Capacity Section
            const Text("Room Capacity", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [1, 2, 3, 4].map((cap) => _buildCapacityOption(cap, primaryNavy)).toList(),
            ),

            const SizedBox(height: 32),

            // Room Amenities Section
            const Text("Room Amenities", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _buildAmenityChip("Air Conditioner", Icons.ac_unit, primaryNavy),
                _buildAmenityChip("Attached Bathroom", Icons.bathtub, primaryNavy),
                _buildAmenityChip("Hot Water", Icons.hot_tub, primaryNavy),
              ],
            ),

            const SizedBox(height: 48),

            // Main Action Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryNavy,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  // Logic to save room data
                  Navigator.pop(context);
                },
                child: const Text("Create Room", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        TextField(
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: const Color(0xFFF8F9FA),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ],
    );
  }

  Widget _buildCapacityOption(int value, Color primary) {
    bool isSelected = _selectedCapacity == value;
    return GestureDetector(
      onTap: () => setState(() => _selectedCapacity = value),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: isSelected ? primary : Colors.grey, width: 2),
              color: isSelected ? primary : Colors.transparent,
            ),
            child: isSelected ? const Icon(Icons.check, size: 12, color: Colors.white) : null,
          ),
          const SizedBox(width: 8),
          Text("$value Share", style: TextStyle(color: isSelected ? primary : Colors.black, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }

  Widget _buildAmenityChip(String label, IconData icon, Color primary) {
    bool isSelected = _selectedAmenities.contains(label);
    return FilterChip(
      label: Text(label),
      avatar: Icon(icon, size: 18, color: isSelected ? Colors.white : primary),
      selected: isSelected,
      onSelected: (bool selected) {
        setState(() {
          selected ? _selectedAmenities.add(label) : _selectedAmenities.remove(label);
        });
      },
      selectedColor: primary,
      checkmarkColor: Colors.white,
      labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black),
      backgroundColor: Colors.grey[100],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8), side: BorderSide.none),
    );
  }
}