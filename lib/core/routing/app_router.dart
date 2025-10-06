import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/models/onboarding_page.dart';
import '../../data/models/welcome_page.dart';
import '../../ui/home/home_screen.dart';
import '../../ui/screens/onboarding/onboarding_viewmodel.dart';
import '../../ui/screens/splash/splash_screen.dart';
import '../../ui/screens/onboarding/onboarding_screen.dart';
import '../../ui/screens/welcome/welcome_screen.dart';
import '../../ui/screens/welcome/welcome_wiewmodel.dart';

class AppRouter {
  static const splash = '/splash';
  static const home = '/';
  static const onboarding = '/onboarding';
  static const welcome = '/welcome';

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
