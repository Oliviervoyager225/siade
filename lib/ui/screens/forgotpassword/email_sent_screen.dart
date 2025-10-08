import 'package:flutter/material.dart';
import 'package:siade/core/constants/app_colors.dart';
import 'package:siade/core/extensions/context_extensions.dart';
import '../../../core/constants/app_font_sizes.dart';
import '../../../core/constants/app_spacing.dart';

class EmailSentScreen extends StatelessWidget {
  final String email;

  const EmailSentScreen({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    final r = context.responsive;

    return Scaffold(
      backgroundColor: const Color(0xFF232222),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: r.paddingSymmetric(horizontal: 6.0, vertical: 4.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: r.spacing(AppSpacing.xxl)),

                // Titre
                Text(
                  'Réinitialiser le mot de passe',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: r.fontSize(6.0),
                    fontWeight: FontWeight.w900,
                    color: AppColors.textPrimary,
                    fontFamily: 'Poppins',
                  ),
                ),

                SizedBox(height: r.spacing(AppSpacing.xxl1)),

                // Icône Email
                Center(
                  child: Icon(
                    Icons.mail_outline,
                    size: r.iconSize(30.0),
                    color: const Color(0xFF0084D6),
                  ),
                ),

                SizedBox(height: r.spacing(AppSpacing.xxl)),

                // Message
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: r.fontSize(AppFontSizes.body),
                      color: AppColors.textPrimary,
                      fontFamily: 'Poppins',
                    ),
                    children: [
                      const TextSpan(text: 'Nous avons envoyé un e-mail à\n'),
                      TextSpan(
                        text: email,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const TextSpan(
                        text:
                            ' avec des instructions pour réinitialiser votre mot de passe.',
                      ),
                    ],
                  ),
                ),

                SizedBox(height: r.spacing(AppSpacing.xxl1)),

                // Bouton Connexion avec code
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      '/verify-code',
                      arguments: email,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0084D6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(r.radius(2.0)),
                    ),
                    elevation: 8,
                    shadowColor: Colors.white.withOpacity(0.3),
                    padding: EdgeInsets.symmetric(vertical: r.height(2.0)),
                  ),
                  child: Text(
                    'Connexion avec code',
                    style: TextStyle(
                      fontSize: r.fontSize(AppFontSizes.title),
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: 'Poppins',
                    ),
                  ),
                ),

                SizedBox(height: r.spacing(AppSpacing.xxl)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
