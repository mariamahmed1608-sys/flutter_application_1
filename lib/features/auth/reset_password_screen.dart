import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/validators.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_text_field.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _passController = TextEditingController();
  final _confirmController = TextEditingController();

  String? _passError;
  String? _confirmError;
  bool _isPassValid = false;
  bool _isConfirmValid = false;
  int _strength = 0;

  void _onPassChanged(String val) {
    setState(() {
      _strength = AppValidators.getPasswordStrength(val);
      _passError = AppValidators.validatePassword(val);
      _isPassValid = _passError == null && val.isNotEmpty;
      if (_confirmController.text.isNotEmpty) {
        _onConfirmChanged(_confirmController.text);
      }
    });
  }

  void _onConfirmChanged(String val) {
    setState(() {
      if (val.isEmpty) {
        _confirmError = 'من فضلك أعد إدخال كلمة المرور';
        _isConfirmValid = false;
      } else if (val != _passController.text) {
        _confirmError = 'كلمة المرور غير متطابقة';
        _isConfirmValid = false;
      } else {
        _confirmError = null;
        _isConfirmValid = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Color strengthColor = AppColors.border;
    String strengthText = '';
    if (_strength == 1) {
      strengthColor = AppColors.error;
      strengthText = 'ضعيفة';
    } else if (_strength == 2) {
      strengthColor = AppColors.warning;
      strengthText = 'متوسطة';
    } else if (_strength == 3) {
      strengthColor = AppColors.success;
      strengthText = 'قوية';
    }

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'إنشاء كلمة مرور جديدة',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'اختر كلمة مرور قوية لحماية حسابك',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 15),
              ),
              const SizedBox(height: 28),
              CustomTextField(
                label: 'كلمة المرور الجديدة',
                hint: 'أدخل كلمة المرور الجديدة',
                controller: _passController,
                isPassword: true,
                errorText: _passError,
                isValid: _isPassValid,
                onChanged: _onPassChanged,
              ),
              const SizedBox(height: 12),
              // مقياس قوة كلمة المرور
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 5,
                      decoration: BoxDecoration(
                        color: _strength >= 1 ? strengthColor : AppColors.border,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Container(
                      height: 5,
                      decoration: BoxDecoration(
                        color: _strength >= 2 ? strengthColor : AppColors.border,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Container(
                      height: 5,
                      decoration: BoxDecoration(
                        color: _strength >= 3 ? strengthColor : AppColors.border,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  if (strengthText.isNotEmpty) ...[
                    const SizedBox(width: 12),
                    Text(
                      strengthText,
                      style: TextStyle(
                        color: strengthColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 20),
              CustomTextField(
                label: 'تأكيد كلمة المرور',
                hint: 'أعد إدخال كلمة المرور',
                controller: _confirmController,
                isPassword: true,
                errorText: _confirmError,
                isValid: _isConfirmValid,
                onChanged: _onConfirmChanged,
              ),
              const SizedBox(height: 36),
              CustomButton(
                text: 'حفظ كلمة المرور',
                isEnabled: _isPassValid && _isConfirmValid,
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('تم تغيير كلمة المرور بنجاح'),
                      backgroundColor: AppColors.success,
                    ),
                  );
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
