import 'package:flutter/material.dart';
import '../../../core/widgets/custom_service_header.dart';

class ConfirmServiceScreen extends StatelessWidget {
  const ConfirmServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FA),
        body: Column(
          children: [
            const CustomServiceHeader(title: 'تأكيد تنفيذ الخدمة'),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  const Text(
                    'هل انتهيت من تنفيذ الخدمة؟',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF0A2239)),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'اختر الحالة الأقرب لما حدث معك، لنساعدك بشكل أنسب.',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  const SizedBox(height: 24),
                  // كارت نعم
                  _buildOptionCard(
                    title: 'نعم، قمت بتنفيذ الخدمة',
                    subtitle: 'أريد التقييم ومشاركة تجربتي.',
                    bgColor: const Color(0xFFE8F5E9),
                    borderColor: const Color(0xFF2E7D32),
                    iconBgColor: const Color(0xFF1B8A3D),
                    icon: Icons.star,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('شكراً لمشاركتك! تم تسجيل إتمام الخدمة.')),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  // كارت لا
                  _buildOptionCard(
                    title: 'لا، أريد الإبلاغ عن مشكلة',
                    subtitle: 'واجهت مشكلة أثناء تنفيذ الخدمة أو لم أتمكن من إتمامها.',
                    bgColor: const Color(0xFFFFF3E0),
                    borderColor: const Color(0xFFEF6C00),
                    iconBgColor: const Color(0xFFB45309),
                    icon: Icons.warning_amber_rounded,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('سيتم فتح نموذج الإبلاغ عن مشكلة')),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionCard({
    required String title,
    required String subtitle,
    required Color bgColor,
    required Color borderColor,
    required Color iconBgColor,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor.withOpacity(0.5)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: Colors.white, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0A2239))),
                  const SizedBox(height: 4),
                  Text(subtitle, style: const TextStyle(fontSize: 13, color: Colors.black54)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
