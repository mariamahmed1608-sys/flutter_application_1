import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/theme/app_theme.dart';
import 'features/onboarding/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://vymqgzotubujdclpnosu.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InZ5bXFnem90dWJ1amRjbHBub3N1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTM4ODIzNTgsImV4cCI6MjEwOTQ1ODM1OH0.-2RtKVYM5XuaVYwX7jYKPL8dRwrpCAH4NFkq23gMGhg',
  );

  runApp(const DalilakApp());
}

class DalilakApp extends StatelessWidget {
  const DalilakApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'دليلك',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
      home: const SplashScreen(),
    );
  }
}
