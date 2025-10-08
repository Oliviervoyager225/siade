import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/models/onboarding_page.dart';
import '../../data/models/welcome_page.dart';
import '../../ui/home/home_screen.dart';
import '../../ui/screens/forgotpassword/email_sent_screen.dart';
import '../../ui/screens/forgotpassword/forgot_password_screen.dart';
import '../../ui/screens/forgotpassword/forgot_password_viewmodel.dart';
import '../../ui/screens/forgotpassword/verify_code_screen.dart';
import '../../ui/screens/onboarding/onboarding_viewmodel.dart';
import '../../ui/screens/register/register_screen.dart';
import '../../ui/screens/register/register_viewmodel.dart';
import '../../ui/screens/splash/splash_screen.dart';
import '../../ui/screens/onboarding/onboarding_screen.dart';
import '../../ui/screens/welcome/welcome_screen.dart';
import '../../ui/screens/welcome/welcome_wiewmodel.dart';
import '../../ui/screens/login/login_screen.dart';
import '../../ui/screens/login/login_viewmodel.dart';

class AppRouter {
  static const splash = '/splash';
  static const home = '/';
  static const onboarding = '/onboarding';
  static const welcome = '/welcome';
  static const login = '/login';
  static const register = '/register';
  static const forgotPassword = '/forgotPassword';
  static const emailSent = '/email-sent';
  static const verifyCode = '/verify-code';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _fadeRoute(const SplashAnimation(), settings);
      case home:
        return _fadeRoute(const HomeScreen(), settings);
      case onboarding:
        return MaterialPageRoute(
          builder: (_) => ChangeNotifierProvider(
            create: (_) => OnboardingViewModel(onboardingPages),
            child: const OnboardingScreen(),
          ),
        );
      case welcome:
        return MaterialPageRoute(
          builder: (_) => ChangeNotifierProvider(
            create: (_) => WelcomePageViewModel(
              const WelcomePage(
                imageAsset: 'assets/images/onb1.png',
                title:
                    "Bienvenue au salon international de l'IA de la Défense et de l'Espace",
                description:
                    "Découvrez l'ensemble de nos services ainsi que nos divers stands.",
              ),
            ),
            child: const WelcomeScreen(),
          ),
        );
      case login:
        return MaterialPageRoute(
          builder: (_) => ChangeNotifierProvider(
            create: (_) => LoginViewModel(),
            child: const LoginScreen(),
          ),
        );
      case register:
        return MaterialPageRoute(
          builder: (_) => ChangeNotifierProvider(
            create: (_) => RegisterViewModel(),
            child: const RegisterScreen(),
          ),
        );
      case forgotPassword:
        return MaterialPageRoute(
          builder: (_) => ChangeNotifierProvider(
            create: (_) => ForgotPasswordViewModel(),
            child: const ForgotPasswordScreen(),
          ),
        );
      case emailSent:
        final email = settings.arguments as String;
        return MaterialPageRoute(builder: (_) => EmailSentScreen(email: email));

      case verifyCode:
        final email = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => VerifyCodeScreen(email: email),
        );
      default:
        return _fadeRoute(
          const Scaffold(body: Center(child: Text('Route non trouvée'))),
          settings,
        );
    }
  }

  static PageRouteBuilder _fadeRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }
}
