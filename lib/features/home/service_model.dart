class ServiceStep {
  final int number;
  final String title;
  final String details;

  ServiceStep({
    required this.number,
    required this.title,
    required this.details,
  });
}

class ServiceModel {
  final String id;
  final String title;
  final String category;
  final String description;
  final String fees;
  final String duration;
  final List<String> requiredDocuments;
  final List<ServiceStep> steps;
  final Map<String, List<String>> governoratesAndCenters;

  ServiceModel({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.fees,
    required this.duration,
    required this.requiredDocuments,
    required this.steps,
    required this.governoratesAndCenters,
  });

  // بيانات تجريبية لخدمة استخراج رخصة القيادة المطلوبة في التاسك
  static ServiceModel get drivingLicenseMock => ServiceModel(
        id: '1',
        title: 'استخراج رخصة قيادة خاصة لأول مرة',
        category: 'خدمات المرور',
        description:
            'دليل شامل لاستخراج رخصة القيادة الخاصة في مصر بالخطوات والأوراق المطلوبة والرسوم المقررة.',
        fees: 'حوالي ١,٢٥٠ جنيه مصري (شاملة الكشف الطبي والضريبة والملف)',
        duration: 'يوم عمل واحد (بعد اجتياز الاختبار النظري والعملي)',
        requiredDocuments: [
          'أصل بطاقة الرقم القومي سارية + صورتين منها',
          'شهادة المؤهل الدراسي (أصل للاطلاع وصورة)',
          '٤ صور شخصية حديثة مقاس ٤×٦ خلفية بيضاء',
          'شهادة كشف طبي (باطنة ونظر) معتمدة من المرور',
          'نموذج ٢٥٦ مرور (يُشترى من وحدة المرور)',
        ],
        steps: [
          ServiceStep(
            number: 1,
            title: 'التوجه لوحدة المرور التابع لها',
            details: 'اذهب لوحدة المرور المدونة في بطاقة الرقم القومي في المواعيد الرسمية.',
          ),
          ServiceStep(
            number: 2,
            title: 'شراء الملف والكشف الطبي',
            details: 'اشترِ نموذج ٢٥٦ وأجرِ الكشف الطبي (النظر والباطنة) داخل الوحدة.',
          ),
          ServiceStep(
            number: 3,
            title: 'اختبار الإشارات والقيادة',
            details: 'ادخل اختبار الإشارات على الكمبيوتر ثم اختبار القيادة العملي.',
          ),
          ServiceStep(
            number: 4,
            title: 'التصوير واستلام الرخصة',
            details: 'بعد النجاح وسداد الرسوم، يتم التصوير واستلام الرخصة في نفس اليوم.',
          ),
        ],
        governoratesAndCenters: {
          'القاهرة': ['وحدة مرور القاهرة الجديدة', 'وحدة مرور مدينة نصر', 'وحدة مرور المعادي'],
          'الجيزة': ['وحدة مرور الدقي', 'وحدة مرور ٦ أكتوبر', 'وحدة مرور فيصل'],
          'الإسكندرية': ['وحدة مرور محرم بك', 'وحدة مرور أبيس', 'وحدة مرور طوسون'],
        },
      );
}
