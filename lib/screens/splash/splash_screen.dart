import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../providers/auth_provider.dart';
import '../../providers/settings_provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _fade = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 600),
  )..forward();

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 1800), _next);
  }

  void _next() {
    if (!mounted) return;
    final seen = context.read<SettingsProvider>().onboardingSeen;
    final loggedIn = context.read<AuthProvider>().isLoggedIn;
    final route = !seen
        ? AppRoutes.onboarding
        : (loggedIn ? AppRoutes.home : AppRoutes.login);
    Navigator.of(context).pushReplacementNamed(route);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _fade.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FadeTransition(
          opacity: CurvedAnimation(parent: _fade, curve: Curves.easeOut),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('EMBER', style: AppText.displayMobile),
              const SizedBox(height: 16),
              Container(width: 48, height: 1, color: AppColors.primary),
              const SizedBox(height: 16),
              Text('ROASTERY & SUBSCRIPTION', style: AppText.labelMd),
            ],
          ),
        ),
      ),
    );
  }
}
