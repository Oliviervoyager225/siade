import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/routing/app_router.dart';

class SplashAnimation extends StatefulWidget {
  const SplashAnimation({super.key});

  @override
  State<SplashAnimation> createState() => _SplashAnimationState();
}

class _SplashAnimationState extends State<SplashAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _circle;
  late final Animation<double> _logoFade;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: AppConstants.splashTotal, // ex: 1800ms
    );

    _circle = CurvedAnimation(
      parent: _controller,
      curve: Interval(
        0.0,
        AppConstants.splashCirclePart,
        curve: Curves.fastOutSlowIn,
      ),
    );

    // 35% finaux: logo en fondu
    _logoFade = CurvedAnimation(
      parent: _controller,
      curve: Interval(AppConstants.splashCirclePart, 1.0, curve: Curves.easeIn),
    );

    _controller.addStatusListener((s) {
      if (s == AnimationStatus.completed && mounted) {
        Navigator.of(context).pushReplacementNamed(AppRouter.onboarding);
      }
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final maxCircle = size.width * AppConstants.splashCircleScale;
    final current = _circle.value * maxCircle;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: current.clamp(0, maxCircle),
              height: current.clamp(0, maxCircle),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary,
              ),
            ),
            FadeTransition(
              opacity: _logoFade,
              child: Image.asset(AppConstants.splashLogo, height: 120),
            ),
          ],
        ),
      ),
    );
  }
}
