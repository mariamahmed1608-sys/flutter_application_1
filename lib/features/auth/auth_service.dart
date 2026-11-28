import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  static final _supabase = Supabase.instance.client;

  // تسجيل الدخول عبر قاعدة البيانات الحقيقية
  static Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await _supabase.auth.signInWithPassword(
        email: email.trim(),
        password: password,
      );

      if (response.user != null) {
        final fullName = response.user!.userMetadata?['full_name'] ?? 'مستخدم دليلك';
        return {
          'success': true,
          'user': {'name': fullName, 'email': response.user!.email},
        };
      }
      return {'success': false, 'message': 'تعذر تسجيل الدخول، حاول مرة أخرى'};
    } on AuthException catch (e) {
      if (e.message.contains('Invalid login credentials')) {
        return {'success': false, 'message': 'البريد الإلكتروني أو كلمة المرور غير صحيحة'};
      }
      if (e.message.contains('Email not confirmed')) {
        return {'success': false, 'message': 'يرجى تأكيد بريدك الإلكتروني أولاً'};
      }
      return {'success': false, 'message': e.message};
    } catch (e) {
      return {'success': false, 'message': 'حدث خطأ في الاتصال بقاعدة البيانات'};
    }
  }

  // إنشاء حساب جديد في قاعدة البيانات الحقيقية
  static Future<Map<String, dynamic>> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _supabase.auth.signUp(
        email: email.trim(),
        password: password,
        data: {'full_name': name.trim()},
      );

      if (response.user != null) {
        return {'success': true, 'message': 'تم إنشاء الحساب بنجاح في قاعدة البيانات'};
      }
      return {'success': false, 'message': 'تعذر إنشاء الحساب'};
    } on AuthException catch (e) {
      if (e.message.contains('User already registered')) {
        return {'success': false, 'message': 'هذا البريد الإلكتروني مسجل بالفعل'};
      }
      return {'success': false, 'message': e.message};
    } catch (e) {
      return {'success': false, 'message': 'حدث خطأ في الاتصال بقاعدة البيانات'};
    }
  }
}
