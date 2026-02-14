import 'package:flutter/material.dart';

class TenantProfilePage extends StatelessWidget {
  const TenantProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryNavy = Color(0xFF1A237E);
    const Color backgroundGrey = Color(0xFFF5F5F5);

    return Scaffold(
      backgroundColor: backgroundGrey,
      appBar: AppBar(
        title: const Text("John Smith", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Top Section: Profile + Documents
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                   BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: Row(
                children: [
                  // Profile Image
                  Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(16),
                      image: const DecorationImage(
                        image: NetworkImage('https://i.pravatar.cc/300'), // Placeholder
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Documents Grid
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                         Padding(
                           padding: const EdgeInsets.only(bottom: 8.0, right: 4.0),
                           child: Text("Documents", style: TextStyle(color: Colors.grey[600], fontSize: 13)),
                         ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            _buildDocIcon(Icons.description_outlined, "Lease\nAgreement"),
                            const SizedBox(width: 12),
                            _buildDocIcon(Icons.badge_outlined, "ID Card"),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            _buildDocIcon(Icons.badge_outlined, "ID Card"),
                             const SizedBox(width: 12),
                            _buildDocIcon(Icons.add, "Upload New", isAction: true),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Basic Details Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                 boxShadow: [
                   BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   const Text("Basic Details", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
                   const SizedBox(height: 16),
                   _buildDetailRow("Join Date", "2025-11-14", "\$500", isAmount: true),
                   const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Divider(height: 1)),
                   _buildDetailRowWithTag("Next Due Date", "2026-02-12", "Overdue: 1 day", Colors.red),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Payment History Header
            Row(
              children: [
                const Text("Payment History", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
                const SizedBox(width: 8),
                Text("(30-Day Cycle)", style: TextStyle(color: Colors.grey[600], fontSize: 14)),
              ],
            ),
            const SizedBox(height: 16),

            // Payment List (Manually building to match exact layouts)
            _buildOverduePaymentCard("Cycle 4 - Due Feb 12, 2026", "Overdue: 1 day"),
            const SizedBox(height: 12),
            _buildPaidPaymentCard("Cycle 3 - Jan 13, 2026", "\$750", "Paid (Jan 12)"),
            const SizedBox(height: 12),
            _buildPaidPaymentCard("Cycle 1 - Nov 14, 2025", "\$750", "Dec 14"), // Typo in image "Aycle 1", assuming Cycle 1
          ],
        ),
      ),
    );
  }

  Widget _buildDocIcon(IconData icon, String label, {bool isAction = false}) {
    return Column(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: isAction ? const Color(0xFF1565C0) : Colors.grey[50], // Using primary blue for action
            borderRadius: BorderRadius.circular(12),
            border: isAction ? null : Border.all(color: Colors.grey.shade200),
          ),
          child: Icon(icon, color: isAction ? Colors.white : Colors.grey[400], size: 24),
        ),
        const SizedBox(height: 6),
        Text(
          label, 
          style: TextStyle(
            fontSize: 10, 
            color: isAction ? Colors.blue[800] : Colors.grey[400],
            fontWeight: isAction ? FontWeight.bold : FontWeight.normal,
            height: 1.2
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value, String endText, {bool isAmount = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text("$label: ", style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black87)),
            Text(value, style: TextStyle(color: Colors.grey[600])),
          ],
        ),
        Text(endText, style: TextStyle(fontWeight: FontWeight.bold, color: isAmount ? Colors.green : Colors.black, fontSize: 16)),
      ],
    );
  }

  Widget _buildDetailRowWithTag(String label, String value, String tagText, Color tagColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text("$label: ", style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black87)),
            Text(value, style: TextStyle(color: Colors.black)),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: tagColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(tagText, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildOverduePaymentCard(String title, String status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
         boxShadow: [
           BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 5, offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 15)),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              status,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildPaidPaymentCard(String title, String amount, String dateTag) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
           BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 5, offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 15))),
          Text(amount, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF4CAF50),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              dateTag,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
