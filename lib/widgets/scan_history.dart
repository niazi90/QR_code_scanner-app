import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../controllers/scanner_controller.dart';


class ScanHistory extends StatelessWidget {
  final List<ScanResult> items;
  
  const ScanHistory({
    super.key,
    required this.items,
  });
  
  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.history,
              size: 60,
              // ignore: deprecated_member_use
              color: Colors.white.withOpacity(0.3),
            ),
            const SizedBox(height: 16),
            Text(
              'No scan history yet',
              style: GoogleFonts.poppins(
                fontSize: 16,
                // ignore: deprecated_member_use
                color: Colors.white.withOpacity(0.5),
              ),
            ),
            Text(
              'Scan your first QR code!',
              style: GoogleFonts.poppins(
                fontSize: 14,
                // ignore: deprecated_member_use
                color: Colors.white.withOpacity(0.3),
              ),
            ),
          ],
        ),
      );
    }
    
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final scan = items[index];
        return _buildScanItem(scan);
      },
    );
  }
  
  Widget _buildScanItem(ScanResult scan) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(15),
        // ignore: deprecated_member_use
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            // ignore: deprecated_member_use
            color: _getTypeColor(scan.type).withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            _getTypeIcon(scan.type),
            color: _getTypeColor(scan.type),
          ),
        ),
        title: Text(
          _truncateText(scan.content, 40),
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    // ignore: deprecated_member_use
                    color: _getTypeColor(scan.type).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    scan.type,
                    style: GoogleFonts.poppins(
                      fontSize: 10,
                      color: _getTypeColor(scan.type),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  DateFormat('MMM dd, HH:mm').format(scan.timestamp),
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    // ignore: deprecated_member_use
                    color: Colors.white.withOpacity(0.5),
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: IconButton(
          icon: Icon(
            Icons.arrow_forward_ios,
            size: 16,
            // ignore: deprecated_member_use
            color: Colors.white.withOpacity(0.3),
          ),
          onPressed: () {
            // View scan details
            Get.toNamed('/result', arguments: scan);
          },
        ),
      ),
    );
  }
  
  String _truncateText(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }
  
  Color _getTypeColor(String type) {
    switch (type.toLowerCase()) {
      case 'url':
        return const Color(0xFF6C63FF);
      case 'email':
        return const Color(0xFF36D1DC);
      case 'contact':
        return const Color(0xFFFF6584);
      case 'wifi':
        return const Color(0xFF4CAF50);
      case 'phone':
        return const Color(0xFFFF9800);
      case 'sms':
        return const Color(0xFF2196F3);
      case 'location':
        return const Color(0xFF9C27B0);
      case 'app store':
        return const Color(0xFFFF5722);
      default:
        return const Color(0xFF607D8B);
    }
  }
  
  IconData _getTypeIcon(String type) {
    switch (type.toLowerCase()) {
      case 'url':
        return Icons.link;
      case 'email':
        return Icons.email;
      case 'contact':
        return Icons.contact_page;
      case 'wifi':
        return Icons.wifi;
      case 'phone':
        return Icons.phone;
      case 'sms':
        return Icons.sms;
      case 'location':
        return Icons.location_on;
      case 'app store':
        return Icons.shopping_bag;
      default:
        return Icons.text_fields;
    }
  }
}