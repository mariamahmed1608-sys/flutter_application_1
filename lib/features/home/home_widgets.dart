import 'package:flutter/material.dart';
import '../service_flow/screens/service_details_screen.dart';

Widget buildHomeSectionHeader(String title, String action) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF0A2239))),
      Text(action, style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w600)),
    ],
  );
}

Widget buildSuggestedServiceCard(
  BuildContext context, {
  required String category,
  required String title,
  required String subtitle,
  required IconData icon,
}) {
  return InkWell(
    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ServiceDetailsScreen())),
    child: Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFF0A2239), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(color: const Color(0xFFF0F4F8), borderRadius: BorderRadius.circular(6)),
                  child: Text(category, style: const TextStyle(fontSize: 10, color: Color(0xFF0A2239), fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 4),
                Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF0A2239))),
                Text(subtitle, style: const TextStyle(fontSize: 11, color: Colors.grey), maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          const CircleAvatar(
            radius: 14,
            backgroundColor: Color(0xFFF5F7FA),
            child: Icon(Icons.arrow_back, size: 16, color: Color(0xFF0A2239)),
          ),
        ],
      ),
    ),
  );
}

Widget buildSearchChip(String label) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.search, size: 14, color: Colors.grey),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF0A2239), fontWeight: FontWeight.w500)),
      ],
    ),
  );
}

Widget buildCategoryCard(String title, String subtitle, IconData icon) {
  return Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          children: [
            Icon(icon, color: const Color(0xFF0A2239), size: 20),
            const SizedBox(width: 6),
            Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF0A2239)))),
          ],
        ),
        const SizedBox(height: 6),
        Text(subtitle, style: const TextStyle(fontSize: 10, color: Colors.grey), maxLines: 2, overflow: TextOverflow.ellipsis),
      ],
    ),
  );
}

Widget buildHowItWorksRow(String step, String title, String desc) {
  return Row(
    children: [
      CircleAvatar(
        radius: 14,
        backgroundColor: const Color(0xFF0A2239),
        child: Text(step, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF0A2239))),
            Text(desc, style: const TextStyle(fontSize: 11, color: Colors.grey)),
          ],
        ),
      ),
    ],
  );
}
