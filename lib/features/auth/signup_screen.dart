import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/validators.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_text_field.dart';
import 'auth_service.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  String? _nameError;
  String? _emailError;
  String? _passwordError;
  String? _confirmError;

  bool _isNameValid = false;
  bool _isEmailValid = false;
  bool _isPasswordValid = false;
  bool _isConfirmValid = false;
  bool _agreedToTerms = false;
  bool _isLoading = false;

  void _validateName(String val) {
    setState(() {
      _nameError = AppValidators.validateName(val);
      _isNameValid = _nameError == null && val.isNotEmpty;
    });
  }

  void _validateEmail(String val) {
    setState(() {
      _emailError = AppValidators.validateEmail(val);
      _isEmailValid = _emailError == null && val.isNotEmpty;
    });
  }

  void _validatePassword(String val) {
    setState(() {
      _passwordError = AppValidators.validatePassword(val);
      _isPasswordValid = _passwordError == null && val.isNotEmpty;
      if (_confirmController.text.isNotEmpty) {
        _validateConfirm(_confirmController.text);
      }
    });
  }

  void _validateConfirm(String val) {
    setState(() {
      if (val.isEmpty) {
        _confirmError = 'من فضلك أعد إدخال كلمة المرور';
        _isConfirmValid = false;
      } else if (val != _passwordController.text) {
        _confirmError = 'كلمة المرور غير متطابقة';
        _isConfirmValid = false;
      } else {
        _confirmError = null;
        _isConfirmValid = true;
      }
    });
  }

  bool get _isFormReady =>
      _isNameValid &&
      _isEmailValid &&
      _isPasswordValid &&
      _isConfirmValid &&
      _agreedToTerms;

  Future<void> _handleSignUp() async {
    setState(() => _isLoading = true);

    final result = await AuthService.signUp(
      name: _nameController.text,
      email: _emailController.text,
      password: _passwordController.text,
    );

    if (!mounted) return;
    setState(() => _isLoading = false);

    if (result['success'] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تم إنشاء الحساب بنجاح! يمكنك تسجيل الدخول الآن'),
          backgroundColor: AppColors.success,
        ),
      );
      Navigator.pop(context);
    } else {
      setState(() {
        _emailError = result['message'];
        _isEmailValid = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'إنشاء حساب جديد',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'أنشئ حسابك للاستفادة من كافة خدمات دليل المعاملات',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
              ),
              const SizedBox(height: 24),
              CustomTextField(
                label: 'الاسم الكامل',
                hint: 'أدخل اسمك ثلاثي',
                controller: _nameController,
                errorText: _nameError,
                isValid: _isNameValid,
                onChanged: _validateName,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'البريد الإلكتروني',
                hint: 'example@email.com',
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                errorText: _emailError,
                isValid: _isEmailValid,
                onChanged: _validateEmail,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'كلمة المرور',
                hint: '٨ أحرف على الأقل (حرف كبير، صغير، رقم، رمز)',
                controller: _passwordController,
                isPassword: true,
                errorText: _passwordError,
                isValid: _isPasswordValid,
                onChanged: _validatePassword,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'تأكيد كلمة المرور',
                hint: 'أعد كتابة كلمة المرور',
                controller: _confirmController,
                isPassword: true,
                errorText: _confirmError,
                isValid: _isConfirmValid,
                onChanged: _validateConfirm,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Checkbox(
                    value: _agreedToTerms,
                    activeColor: AppColors.primary,
                    onChanged: (val) {
                      setState(() {
                        _agreedToTerms = val ?? false;
                      });
                    },
                  ),
                  const Expanded(
                    child: Text(
                      'أوافق على الشروط والأحكام وسياسة الخصوصية',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13.5,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              CustomButton(
                text: 'إنشاء حساب',
                isEnabled: _isFormReady,
                isLoading: _isLoading,
                onPressed: _handleSignUp,
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
