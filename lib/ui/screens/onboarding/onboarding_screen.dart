import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_theme.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_font_sizes.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/extensions/context_extensions.dart';
import 'onboarding_viewmodel.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pageCtrl = PageController();

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<OnboardingViewModel>();
    final r = context.responsive; // <-- Utilise l'extension

    return Scaffold(
      backgroundColor: AppTheme.bgColor,
      body: SafeArea(
        child: Column(
          children: [
            // Bouton Passer
            Padding(
              padding: r.paddingSymmetric(horizontal: 5.0, vertical: 0),
              child: Row(
                children: [
                  const Spacer(),
                  TextButton(
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () => Navigator.of(
                      context,
                    ).pushReplacementNamed(AppRouter.welcome),
                    child: Text(
                      'Passer',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: r.fontSize(AppFontSizes.body),
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // PageView
            Expanded(
              child: PageView.builder(
                controller: _pageCtrl,
                itemCount: vm.pages.length,
                onPageChanged: vm.setIndex,
                itemBuilder: (_, i) {
                  final p = vm.pages[i];
                  return SingleChildScrollView(
                    child: Column(
                      children: [
                        SizedBox(height: r.spacing(AppSpacing.sm)),

                        // Image
                        SizedBox(
                          height: r.height(35), // 35% de la hauteur
                          child: Padding(
                            padding: r.paddingSymmetric(horizontal: 6.0),
                            child: Image.asset(
                              p.imageAsset,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),

                        SizedBox(height: r.spacing(AppSpacing.xxl)),
                        _Dots(count: vm.pages.length, active: vm.index),
                        SizedBox(height: r.spacing(AppSpacing.xxl1)),

                        // Titre
                        Padding(
                          padding: r.paddingSymmetric(horizontal: 5.0),
                          child: Text(
                            p.title,
                            textAlign: TextAlign.center,
                            style: AppTheme.headline.copyWith(
                              fontSize: r.fontSize(AppFontSizes.headline),
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ),

                        SizedBox(height: r.spacing(AppSpacing.lg)),

                        // Description
                        Padding(
                          padding: r.paddingSymmetric(horizontal: 5.0),
                          child: Text(
                            p.description,
                            textAlign: TextAlign.center,
                            style: AppTheme.body.copyWith(
                              fontSize: r.fontSize(AppFontSizes.body),
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ),

                        SizedBox(height: r.spacing(AppSpacing.lg)),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Bouton Suivant/Terminer
            Transform.translate(
              offset: Offset(0, -r.height(2)),
              child: Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: r.paddingOnly(right: 5.0, bottom: 3.0),
                  child: SizedBox(
                    width: r.width(28),
                    height: r.height(4.5),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(r.radius(1.0)),
                        ),
                        textStyle: TextStyle(
                          fontSize: r.fontSize(AppFontSizes.caption),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      onPressed: () {
                        if (vm.isLast) {
                          Navigator.of(
                            context,
                          ).pushReplacementNamed(AppRouter.welcome);
                        } else {
                          _pageCtrl.nextPage(
                            duration: const Duration(milliseconds: 350),
                            curve: Curves.easeOut,
                          );
                        }
                      },
                      child: Text(vm.isLast ? 'Terminer' : 'Suivant'),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.count, required this.active});

  final int count;
  final int active;

  @override
  Widget build(BuildContext context) {
    final r = context.responsive;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final selected = i == active;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: EdgeInsets.symmetric(horizontal: r.spacing(1.5)),
          width: r.width(2.5),
          height: r.width(2.5),
          decoration: BoxDecoration(
            color: selected ? AppTheme.primary : Colors.white.withOpacity(0.5),
            shape: BoxShape.circle,
          ),
        );
      }),
    );
  }
}
