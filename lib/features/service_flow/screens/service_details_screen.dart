import 'package:flutter/material.dart';
import 'details_widgets.dart';
import 'required_docs_screen.dart';

class ServiceDetailsScreen extends StatefulWidget {
  const ServiceDetailsScreen({super.key});

  @override
  State<ServiceDetailsScreen> createState() => _ServiceDetailsScreenState();
}

class _ServiceDetailsScreenState extends State<ServiceDetailsScreen> {
  String? selectedGov;
  String? selectedCenter;
  bool isFavorite = false;

  // ربط كل محافظة بالمراكز والأحياء التابعة لها
  final Map<String, List<String>> govCenters = {
    'القاهرة': ['مدينة نصر', 'مصر الجديدة', 'المعادي', 'شبرا'],
    'الجيزة': ['الدقي', 'المهندسين', 'الهرم', '6 أكتوبر'],
    'قنا': ['نجع حمادي', 'قنا', 'دشنا', 'قوص'],
  };

  @override
  Widget build(BuildContext context) {
    final bool isReady = selectedGov != null && selectedCenter != null;
    final List<String> currentCenters = selectedGov != null ? (govCenters[selectedGov] ?? []) : [];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FA),
        body: Column(
          children: [
            Container(
              padding: const EdgeInsets.only(top: 50, left: 20, right: 20, bottom: 24),
              decoration: const BoxDecoration(
                color: Color(0xFF0A2239),
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(24), bottomRight: Radius.circular(24)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.white.withOpacity(0.15),
                            child: IconButton(
                              icon: const Icon(Icons.arrow_forward, color: Colors.white),
                              onPressed: () => Navigator.pop(context),
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Text('تفاصيل الخدمة', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      CircleAvatar(
                        backgroundColor: Colors.white.withOpacity(0.15),
                        child: IconButton(
                          icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border, color: isFavorite ? Colors.redAccent : Colors.white),
                          onPressed: () => setState(() => isFavorite = !isFavorite),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(20)),
                        child: const Text('خدمات وزارة الداخلية', style: TextStyle(color: Colors.white, fontSize: 11)),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: const Color(0xFFFFF8E1), borderRadius: BorderRadius.circular(20)),
                        child: const Text('مُحدّث', style: TextStyle(color: Color(0xFFB45309), fontSize: 11, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text('استخراج رخصة قيادة', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                    child: const Row(
                      children: [
                        Icon(Icons.person_outline, color: Color(0xFF0A2239), size: 28),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('من يحق له الحصول على الخدمة؟', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF0A2239))),
                              SizedBox(height: 4),
                              Text('الأشخاص المستوفون لشروط استخراج رخصة قيادة.', style: TextStyle(fontSize: 12, color: Colors.grey)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('اختر محافظتك', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF0A2239))),
                        const SizedBox(height: 8),
                        buildDetailsDropdown(
                          hint: 'اختر المحافظة',
                          icon: Icons.location_on_outlined,
                          value: selectedGov,
                          items: govCenters.keys.toList(),
                          onChanged: (val) => setState(() {
                            selectedGov = val;
                            selectedCenter = null;
                          }),
                        ),
                        const SizedBox(height: 16),
                        const Text('اختر المركز أو الدائرة', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF0A2239))),
                        const SizedBox(height: 8),
                        buildDetailsDropdown(
                          hint: selectedGov == null ? 'اختر المحافظة أولاً' : 'اختر المركز أو الحي',
                          icon: selectedGov == null ? Icons.lock_outline : Icons.domain_outlined,
                          value: selectedCenter,
                          items: currentCenters,
                          isEnabled: selectedGov != null,
                          onChanged: (val) => setState(() => selectedCenter = val),
                        ),
                        const SizedBox(height: 16),
                        if (!isReady)
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF8FAFC),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: const Column(
                              children: [
                                Icon(Icons.location_on_outlined, color: Colors.grey, size: 28),
                                SizedBox(height: 6),
                                Text('اختر المحافظة والمركز لعرض\nمكان تنفيذ الخدمة', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey, fontSize: 12)),
                              ],
                            ),
                          )
                        else
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(color: const Color(0xFFF0F4F8), borderRadius: BorderRadius.circular(12)),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(color: const Color(0xFF0A2239), borderRadius: BorderRadius.circular(10)),
                                  child: const Icon(Icons.location_on, color: Colors.white),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text('مكان تنفيذ الخدمة', style: TextStyle(fontSize: 11, color: Colors.grey)),
                                      Text('وحدة مرور $selectedCenter', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF0A2239))),
                                      Text('محافظة $selectedGov - دائرة $selectedCenter', style: const TextStyle(fontSize: 11, color: Colors.black54)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(padding: const EdgeInsets.all(16),
decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
const Text('الأوراق والشروط المطلوبة', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF0A2239))),
const SizedBox(height: 12),
const Text('الأوراق', style: TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.bold)),
const SizedBox(height: 8),
buildDetailsBullet('إثبات الهوية', 'مستند الهوية الحالي'),
buildDetailsBullet('المستند السابق', 'إن وُجد حسب نوع الإجراء'),
buildDetailsBullet('صورة شخصية', 'قد تُطلب حسب إجراءات الجهة'),
const Divider(height: 24),
const Text('السن والشروط', style: TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.bold)),
const SizedBox(height: 8),
buildDetailsBullet('السن المطلوب', '20 سنة'),
buildDetailsBullet('إثبات الهوية عند التقديم', ''),
buildDetailsBullet('سداد ما قد يُطلب وفق إجراءات الجهة', ''),
],
),
),
],
),
),
Padding(
padding: const EdgeInsets.all(16.0),
child: SizedBox(
width: double.infinity,
child: ElevatedButton(
style: ElevatedButton.styleFrom(
backgroundColor: isReady ? const Color(0xFF0A2239) : Colors.grey[300],
foregroundColor: isReady ? Colors.white : Colors.grey[600],
padding: const EdgeInsets.symmetric(vertical: 16),
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
),
onPressed: isReady
? () => Navigator.push(
context,
MaterialPageRoute(
builder: (_) => RequiredDocsScreen(
govName: selectedGov!,
centerName: selectedCenter!,
),
),
)
: null,
child: const Text('ابدأ إجراءات الخدمة', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
),
),
),
],
),
),
);
}
}
