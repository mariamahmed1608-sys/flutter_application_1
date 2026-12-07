import 'package:flutter/material.dart';
import 'home_widgets.dart';

class HomeScreen extends StatelessWidget {
  final String userName;
  const HomeScreen({super.key, this.userName = 'مستخدم دليلك'});

  @override
  Widget build(BuildContext context) {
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
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('مرحباً بك يا $userName 👋', style: const TextStyle(color: Colors.white70, fontSize: 13)),
                          const SizedBox(height: 4),
                          const Text('أهلاً بيك في دليلك', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      Stack(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.white.withOpacity(0.15),
                            child: const Icon(Icons.notifications_none, color: Colors.white),
                          ),
                          const Positioned(
                            right: 8,
                            top: 8,
                            child: CircleAvatar(radius: 4, backgroundColor: Colors.red),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                    child: const TextField(
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'ابحث عن الخدمة التي تحتاجها',
                        hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                        icon: Icon(Icons.search, color: Color(0xFF0A2239)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  buildHomeSectionHeader('الخدمات المقترحة', 'عرض المزيد ←'),
                  const SizedBox(height: 12),
                  buildSuggestedServiceCard(context, category: 'الأحوال المدنية', title: 'استخراج شهادة ميلاد رقمية', subtitle: 'تعرف على خطوات استخراج شهادة الميلاد', icon: Icons.description_outlined),
                  buildSuggestedServiceCard(context, category: 'المرور', title: 'تجديد رخصة قيادة', subtitle: 'تعرف على متطلبات وإجراءات التجديد', icon: Icons.credit_card_outlined),
                  buildSuggestedServiceCard(context, category: 'الأحوال المدنية', title: 'استخراج بطاقة رقم قومي', subtitle: 'تعرف على الأوراق المطلوبة وخطوات الاستخراج', icon: Icons.badge_outlined),
                  buildSuggestedServiceCard(context, category: 'السفر والجوازات', title: 'استخراج جواز سفر', subtitle: 'تعرف على الشروط والأوراق المطلوبة', icon: Icons.send_outlined),
                  const SizedBox(height: 20),
                  const Text('الأكثر بحثاً', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF0A2239))),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      buildSearchChip('رخصة قيادة'),
                      buildSearchChip('بطاقة رقم قومي'),
                      buildSearchChip('شهادة ميلاد'),
                      buildSearchChip('جواز سفر'),
                      buildSearchChip('فاتورة كهرباء'),
                      buildSearchChip('كشف تأمينات'),
                    ],
                  ),
                  const SizedBox(height: 24),
                  buildHomeSectionHeader('تصنيفات الجهات', 'عرض المزيد ←'),
                  const SizedBox(height: 12),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.65,
                    children: [
                      buildCategoryCard('وزارة الداخلية', 'المرور - الأحوال المدنية - الجوازات', Icons.verified_user_outlined),
                      buildCategoryCard('المستشفيات', 'الخدمات الطبية والمستشفيات', Icons.local_hospital_outlined),
                      buildCategoryCard('الجامعات', 'الخدمات والشؤون الطلابية', Icons.school_outlined),
                      buildCategoryCard('البنوك', 'الخدمات والمعاملات البنكية', Icons.account_balance_outlined),
                      buildCategoryCard('الشهر العقاري', 'التوثيق والتصديقات والعقود', Icons.gavel_outlined),
                      buildCategoryCard('الكهرباء والطاقة', 'الفواتير والعدادات والتوصيل', Icons.bolt_outlined),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text('كيف يعمل دليلك؟', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF0A2239))),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                    child: Column(
                      children: [
                        buildHowItWorksRow('1', 'ابحث عن الخدمة', 'اكتب اسم الخدمة أو اختر القسم المناسب.'),
                        const SizedBox(height: 14),
                        buildHowItWorksRow('2', 'جهّز أوراقك', 'تعرف على المستندات والشروط قبل التوجه.'),
                        const SizedBox(height: 14),
                        buildHowItWorksRow('3', 'اتبع الدليل للمكان', 'اعرف الجهة والعنوان ومكانك داخل المبنى.'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: const Color(0xFF0A2239), borderRadius: BorderRadius.circular(16)),
                    child: const Row(
                      children: [
                        Icon(Icons.info_outline, color: Colors.white, size: 28),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('جهّز أوراقك قبل التوجه', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                              SizedBox(height: 4),
                              Text('ستوفر وقتك وجهدك عند الوصول لمكان الخدمة.', style: TextStyle(color: Colors.white70, fontSize: 12)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
