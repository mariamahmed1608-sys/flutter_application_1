import 'package:flutter/material.dart';
import '../../../core/widgets/custom_service_header.dart';
import 'confirm_service_screen.dart';

class IndoorGuideScreen extends StatelessWidget {
  const IndoorGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FA),
        body: Column(
          children: [
            const CustomServiceHeader(
              title: 'دليل الوصول داخل المبنى',
              subtitle: 'اعرف المبنى والدور والمكتب المطلوب بسهولة.',
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // 1. كارت المبنى المطلوب + رسم المعالم القريبة
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.apartment, color: Color(0xFF0A2239), size: 22),
                            SizedBox(width: 8),
                            Text('المبنى المطلوب', style: TextStyle(fontSize: 13, color: Colors.grey)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        const Text('مبنى التراخيص الرئيسي - بوابة 2', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0A2239))),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF0F4F8),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _LandmarkItem(icon: Icons.train_outlined, label: 'محطة مترو'),
                              Icon(Icons.arrow_back, size: 16, color: Colors.grey),
                              _LandmarkItem(icon: Icons.local_hospital_outlined, label: 'مستشفى'),
                              Icon(Icons.arrow_back, size: 16, color: Colors.grey),
                              _LandmarkItem(icon: Icons.location_city, label: 'مبنى الخدمة', isTarget: true),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // 2. كارت القسم داخل المبنى
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                    child: const Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Color(0xFFF0F4F8),
                          child: Icon(Icons.account_tree_outlined, color: Color(0xFF0A2239)),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('القسم داخل المبنى', style: TextStyle(fontSize: 12, color: Colors.grey)),
                              SizedBox(height: 2),
                              Text('قسم رخص القيادة الخاصة', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF0A2239))),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // 3. كارتين الدور والغرفة جنب بعض زي التصميم بالظبط
                  Row(
                    children: [
                      Expanded(
                        child: _buildMiniBox(
                          icon: Icons.stairs_outlined,
                          label: 'الدور',
                          value: 'الأول',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildMiniBox(
                          icon: Icons.meeting_room_outlined,
                          label: 'الغرفة / المكتب',
                          value: 'مكتب 12',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // 4. كارت خطوات الوصول للمكتب
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('خطوات الوصول للمكتب', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF0A2239))),
                        SizedBox(height: 10),
                        Text('1. ادخل من البوابة الرئيسية واتجه للسلم الأيمن.', style: TextStyle(fontSize: 13, color: Colors.black87, height: 1.6)),
                        Text('2. اصعد للدور الأول واتجه يسار الممر.', style: TextStyle(fontSize: 13, color: Colors.black87, height: 1.6)),
                        Text('3. ستجد مكتب 12 (شباك استلام الملفات) في نهاية الممر.', style: TextStyle(fontSize: 13, color: Colors.black87, height: 1.6)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // زرار تأكيد تنفيذ الخدمة
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0A2239),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ConfirmServiceScreen())),
                  child: const Text('تأكيد تنفيذ الخدمة', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniBox({required IconData icon, required String label, required String value}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF0A2239), size: 22),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0A2239))),
        ],
      ),
    );
  }
}

class _LandmarkItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isTarget;

  const _LandmarkItem({required this.icon, required this.label, this.isTarget = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 18,
          backgroundColor: isTarget ? const Color(0xFF0A2239) : Colors.white,
          child: Icon(icon, size: 18, color: isTarget ? Colors.white : const Color(0xFF0A2239)),
        ),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 10, fontWeight: isTarget ? FontWeight.bold : FontWeight.normal, color: const Color(0xFF0A2239))),
      ],
    );
  }
}
