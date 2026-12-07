import 'package:flutter/material.dart';
import '../../../core/widgets/custom_service_header.dart';
import 'service_location_screen.dart';

class RequiredDocsScreen extends StatefulWidget {
  final String govName;
  final String centerName;

  const RequiredDocsScreen({
    super.key,
    this.govName = 'القاهرة',
    this.centerName = 'مدينة نصر',
  });

  @override
  State<RequiredDocsScreen> createState() => _RequiredDocsScreenState();
}

class _RequiredDocsScreenState extends State<RequiredDocsScreen> {
  int completedSteps = 1;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FA),
        body: Column(
          children: [
            const CustomServiceHeader(
              title: 'تجهيز الأوراق المطلوبة',
              subtitle: 'جهّز جميع المستندات قبل الانتقال للمرحلة التالية.',
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('تم تجهيز $completedSteps من 3 مستندات', style: const TextStyle(fontWeight: FontWeight.bold)),
                            Text('${(completedSteps / 3 * 100).toInt()}%', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                          ],
                        ),
                        const SizedBox(height: 10),
                        LinearProgressIndicator(
                          value: completedSteps / 3,
                          backgroundColor: Colors.grey[200],
                          color: const Color(0xFF0A2239),
                          minHeight: 8,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildSimpleDocCard(
                    title: 'إثبات الهوية',
                    subtitle: 'تم التجهيز',
                    isDone: true,
                    isLocked: false,
                  ),
                  const SizedBox(height: 12),
                  completedSteps >= 2
                      ? _buildSimpleDocCard(title: 'المستند السابق', subtitle: 'تم التجهيز', isDone: true, isLocked: false)
                      : _buildExpandedDocCard(
                          stepNumber: '2',
                          title: 'المستند السابق',
                          description: 'المستند السابق الخاص بالخدمة، إن وُجد.',
                          source: 'صادر من الجهة المختصة بالخدمة السابقة',
                          onConfirm: () => setState(() => completedSteps = 2),
                        ),
                  const SizedBox(height: 12),
                  if (completedSteps < 2)
                    _buildSimpleDocCard(title: 'صورة شخصية', subtitle: 'مقفولة - أكمل الخطوة السابقة', isDone: false, isLocked: true)
                  else if (completedSteps == 2)
                    _buildExpandedDocCard(
                      stepNumber: '3',
                      title: 'صورة شخصية',
                      description: 'عدد 4 صور شخصية حديثة مقاس 4×6 خلفية بيضاء.',
                      source: 'أي استوديو تصوير معتمد',
                      onConfirm: () => setState(() => completedSteps = 3),
                    )
                  else
                    _buildSimpleDocCard(title: 'صورة شخصية', subtitle: 'تم التجهيز', isDone: true, isLocked: false),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: completedSteps == 3 ? const Color(0xFF0A2239) : Colors.grey[300],
                    foregroundColor: completedSteps == 3 ? Colors.white : Colors.grey[600],
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: completedSteps == 3
                      ? () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ServiceLocationScreen(
                                govName: widget.govName,
                                centerName: widget.centerName,
                              ),
                            ),
                          );
                        }
                      : null,
                  child: const Text('الخطوة التالية', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSimpleDocCard({required String title, required String subtitle, required bool isDone, required bool isLocked}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isLocked ? Colors.grey[100] : Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: isDone ? const Color(0xFF1B8A3D) : Colors.grey[300],
            child: Icon(isDone ? Icons.check : Icons.lock_outline, color: isDone ? Colors.white : Colors.grey),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: isLocked ? Colors.grey : const Color(0xFF0A2239))),
              Text(subtitle, style: TextStyle(fontSize: 12, color: isDone ? const Color(0xFF1B8A3D) : Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildExpandedDocCard({
    required String stepNumber,
    required String title,
    required String description,
    required String source,
    required VoidCallback onConfirm,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF0A2239), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: const Color(0xFF0A2239),
                child: Text(stepNumber, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF0A2239))),
                  const Text('الخطوة الحالية', style: TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ],
          ),
          const Divider(height: 24),
          const Text('ما هو هذا المستند؟', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          Text(description, style: const TextStyle(color: Colors.black54, fontSize: 13)),
          const SizedBox(height: 10),
          const Text('من أين أستخرجه؟', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          Text(source, style: const TextStyle(color: Colors.black54, fontSize: 13)),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0A2239),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: onConfirm,
              icon: const Icon(Icons.check),
              label: const Text('تأكيد أنني جهزت المستند', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}
