import 'package:flutter/material.dart';

Widget buildDetailsDropdown({
  required String hint,
  required IconData icon,
  required String? value,
  required List<String> items,
  required ValueChanged<String?> onChanged,
  bool isEnabled = true,
}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12),
    decoration: BoxDecoration(
      color: isEnabled ? Colors.white : const Color(0xFFF5F7FA),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: isEnabled ? const Color(0xFF0A2239) : Colors.grey.shade300),
    ),
    child: DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: value,
        isExpanded: true,
        hint: Row(
          children: [
            Icon(icon, size: 18, color: isEnabled ? const Color(0xFF0A2239) : Colors.grey),
            const SizedBox(width: 8),
            Text(hint, style: TextStyle(color: isEnabled ? Colors.black87 : Colors.grey, fontSize: 14)),
          ],
        ),
        items: items.map((e) => DropdownMenuItem<String>(value: e, child: Text(e))).toList(),
        onChanged: isEnabled ? onChanged : null,
      ),
    ),
  );
}

Widget buildDetailsBullet(String title, String note) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const Icon(Icons.circle, size: 6, color: Color(0xFF0A2239)),
            const SizedBox(width: 8),
            Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF0A2239))),
          ],
        ),
        if (note.isNotEmpty) Text(note, style: const TextStyle(fontSize: 11, color: Colors.grey)),
      ],
    ),
  );
}
