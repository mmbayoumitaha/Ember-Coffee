import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'data/product_repository.dart';
import 'providers/auth_provider.dart';
import 'providers/products_provider.dart';
import 'providers/settings_provider.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/signup_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/onboarding/onboarding_screen.dart';
import 'screens/product/product_detail_screen.dart';
import 'screens/settings/settings_screen.dart';
import 'screens/splash/splash_screen.dart';
import 'screens/subscription/subscription_screen.dart';
import 'services/auth_service.dart';

class AppRoutes {
  AppRoutes._();

  static const splash = '/';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const signUp = '/sign-up';
  static const home = '/home';
  static const product = '/product';
  static const settings = '/settings';
  static const subscription = '/subscription';
}

class EmberApp extends StatelessWidget {
  const EmberApp({super.key, required this.authService});

  final AuthService authService;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider(authService)),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider(
            create: (_) => ProductsProvider(ProductRepository())),
      ],
      child: MaterialApp(
        title: 'EMBER',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        darkTheme: AppTheme.dark,
        themeMode: ThemeMode.dark,
        initialRoute: AppRoutes.splash,
        routes: {
          AppRoutes.splash: (_) => const SplashScreen(),
          AppRoutes.onboarding: (_) => const OnboardingScreen(),
          AppRoutes.login: (_) => const LoginScreen(),
          AppRoutes.signUp: (_) => const SignUpScreen(),
          AppRoutes.home: (_) => const HomeScreen(),
          AppRoutes.settings: (_) => const SettingsScreen(),
          AppRoutes.subscription: (_) => const SubscriptionScreen(),
        },
        onGenerateRoute: (settings) {
          if (settings.name == AppRoutes.product) {
            final id = settings.arguments as String;
            return MaterialPageRoute(
              settings: settings,
              builder: (_) => ProductDetailScreen(productId: id),
            );
          }
          return null;
        },
      ),
    );
  }
}
