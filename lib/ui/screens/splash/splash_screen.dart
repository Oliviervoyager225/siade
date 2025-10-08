import 'package:flutter/material.dart';
import '../../../core/routing/app_router.dart';
import '../../widgets/rocket_exhaust.dart';

class SplashAnimation extends StatefulWidget {
  const SplashAnimation({super.key});

  @override
  State<SplashAnimation> createState() => _SplashAnimationState();
}

class _SplashAnimationState extends State<SplashAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _riseToLaunchStationAnimation;
  late Animation<double> _liftOffFromLaunchStationAnimation;
  late Animation<double> _logoFadeAnimation;
  late Animation<double> _siadeFadeAnimation;
  bool _isVisible = true;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 4000),
      vsync: this,
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        // Naviguer vers l'onboarding après l'animation
        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted) {
            Navigator.of(context).pushReplacementNamed(AppRouter.onboarding);
          }
        });
      }
    });

    // Logo fusée apparaît au début
    _logoFadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.2, curve: Curves.easeIn),
      ),
    );

    // Montée vers la station de lancement (0-30%)
    _riseToLaunchStationAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.1, 0.3, curve: Curves.easeOut),
      ),
    );

    // Décollage (40-70%)
    _liftOffFromLaunchStationAnimation = Tween<double>(begin: 0, end: 1)
        .animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.4, 0.7, curve: Curves.easeInCirc),
          ),
        );

    // Logo SIADE apparaît après le décollage (70-100%)
    _siadeFadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.7, 1.0, curve: Curves.easeIn),
      ),
    );

    // Cacher la fusée quand elle a décollé
    _controller.addListener(() {
      if (_controller.value > 0.7 && _isVisible) {
        setState(() {
          _isVisible = false;
        });
      }
    });

    // Démarrer l'animation automatiquement
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
          // Fond
          Positioned.fill(child: Container(color: const Color(0xFF232222))),

          // Animation de la fusée (exhaust)
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return RocketExhaustWidget(
                launchProgress: _liftOffFromLaunchStationAnimation.value > 0
                    ? ((screenHeight * 2) *
                              _liftOffFromLaunchStationAnimation.value +
                          screenHeight / 4)
                    : screenHeight / 4 * _riseToLaunchStationAnimation.value,
              );
            },
          ),

          // Logo/Icône de fusée
          // Image PNG de fusée
          if (_isVisible)
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Positioned(
                  left: 0,
                  right: 0,
                  bottom: _liftOffFromLaunchStationAnimation.value > 0
                      ? ((screenHeight * 2) *
                                _liftOffFromLaunchStationAnimation.value +
                            screenHeight / 4)
                      : screenHeight / 4 * _riseToLaunchStationAnimation.value,
                  child: FadeTransition(
                    opacity: _logoFadeAnimation,
                    child: Center(
                      child: Image.asset(
                        'assets/images/iarobot.png', // Remplacez par votre image de fusée
                        height: 100,
                        width: 100,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                );
              },
            ),

          // Logo SIADE qui apparaît après le décollage
          AnimatedBuilder(
            animation: _siadeFadeAnimation,
            builder: (context, child) {
              return Center(
                child: FadeTransition(
                  opacity: _siadeFadeAnimation,
                  child: Image.asset(
                    'assets/images/siade.png',
                    height: 80,
                    // width: 100,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import '../../../core/constants/app_constants.dart';
// import '../../../core/constants/app_colors.dart';
// import '../../../core/routing/app_router.dart';
//
// class SplashAnimation extends StatefulWidget {
//   const SplashAnimation({super.key});
//
//   @override
//   State<SplashAnimation> createState() => _SplashAnimationState();
// }
//
// class _SplashAnimationState extends State<SplashAnimation>
//     with SingleTickerProviderStateMixin {
//   late final AnimationController _controller;
//   late final Animation<double> _circle;
//   late final Animation<double> _logoFade;
//
//   @override
//   void initState() {
//     super.initState();
//
//     _controller = AnimationController(
//       vsync: this,
//       duration: AppConstants.splashTotal, // ex: 1800ms
//     );
//
//     _circle = CurvedAnimation(
//       parent: _controller,
//       curve: Interval(
//         0.0,
//         AppConstants.splashCirclePart,
//         curve: Curves.fastOutSlowIn,
//       ),
//     );
//
//     // 35% finaux: logo en fondu
//     _logoFade = CurvedAnimation(
//       parent: _controller,
//       curve: Interval(AppConstants.splashCirclePart, 1.0, curve: Curves.easeIn),
//     );
//
//     _controller.addStatusListener((s) {
//       if (s == AnimationStatus.completed && mounted) {
//         Navigator.of(context).pushReplacementNamed(AppRouter.onboarding);
//       }
//     });
//
//     _controller.forward();
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     final maxCircle = size.width * AppConstants.splashCircleScale;
//     final current = _circle.value * maxCircle;
//
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       body: Center(
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             Container(
//               width: current.clamp(0, maxCircle),
//               height: current.clamp(0, maxCircle),
//               decoration: const BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: AppColors.primary,
//               ),
//             ),
//             FadeTransition(
//               opacity: _logoFade,
//               child: Image.asset(AppConstants.splashLogo, height: 120),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
