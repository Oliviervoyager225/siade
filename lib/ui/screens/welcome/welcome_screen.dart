import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:siade/ui/screens/welcome/welcome_wiewmodel.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/constants/app_font_sizes.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/routing/app_router.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<WelcomePageViewModel>();
    final page = vm.page;
    final r = context.responsive; // <-- Ajoute l'utilitaire responsive

    return Scaffold(
      backgroundColor: const Color(0xFF232222),
      body: SafeArea(
        child: SingleChildScrollView(
          // <-- Évite les débordements
          child: Column(
            children: [
              // Logos en haut
              Padding(
                padding: r.paddingSymmetric(horizontal: 6.0, vertical: 2.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset(
                      'assets/images/siade.png',
                      height: r.height(2.8), // ~40px sur écran standard
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Image.asset(
                          'assets/images/sahanalytics.png',
                          height: r.height(2.2), // ~24px
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Image principale
              Padding(
                padding: r.paddingAll(6.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(r.radius(4.5)),
                  child: Image.asset("assets/images/welcome.png"),
                ),
              ),
              SizedBox(height: r.spacing(AppSpacing.se)),
              // Divider
              Padding(
                padding: r.paddingSymmetric(horizontal: 10.0, vertical: 1.0),
                child: Divider(
                  color: Colors.white.withOpacity(0.5),
                  thickness: 1,
                ),
              ),
              SizedBox(height: r.spacing(AppSpacing.se)),
              // Texte principal
              Padding(
                padding: r.paddingSymmetric(horizontal: 6.0, vertical: 2.0),
                child: Text(
                  page.title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: r.fontSize(6.0), // ~28px
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
              SizedBox(height: r.spacing(AppSpacing.xl)),
              // Sous-texte
              Padding(
                padding: r.paddingSymmetric(horizontal: 6.0),
                child: Text(
                  page.description,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: r.fontSize(AppFontSizes.body), // ~16px
                    fontFamily: 'Poppins',
                  ),
                ),
              ),

              SizedBox(height: r.spacing(AppSpacing.xxl)),

              // Boutons
              Padding(
                padding: r.paddingSymmetric(horizontal: 6.0, vertical: 3.0),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/login');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0084D6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(r.radius(1.5)),
                          ),
                          elevation: 3,
                          shadowColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                            vertical: r.height(1.6),
                          ),
                        ),
                        child: Text(
                          "Se Connecter",
                          style: TextStyle(
                            fontSize: r.fontSize(3.8), // ~22px
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: r.spacing(6.0)),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, AppRouter.register);
                        },
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(r.radius(1.5)),
                          ),
                          side: const BorderSide(color: Colors.white, width: 2),
                          padding: EdgeInsets.symmetric(
                            vertical: r.height(1.6),
                          ),
                        ),
                        child: Text(
                          "S'inscrire",
                          style: TextStyle(
                            fontSize: r.fontSize(3.8), // ~22px
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: r.spacing(AppSpacing.md)),
            ],
          ),
        ),
      ),
    );
  }
}
