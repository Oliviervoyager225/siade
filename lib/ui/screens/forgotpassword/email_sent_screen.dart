import 'package:flutter/material.dart';
import 'package:siade/core/constants/app_colors.dart';
import 'package:siade/core/extensions/context_extensions.dart';
import '../../../core/constants/app_font_sizes.dart';
import '../../../core/constants/app_spacing.dart';

class EmailSentScreen extends StatefulWidget {
  final String email;

  const EmailSentScreen({super.key, required this.email});

  @override
  State<EmailSentScreen> createState() => _EmailSentScreenState();
}

class _EmailSentScreenState extends State<EmailSentScreen>
    with TickerProviderStateMixin {
  late AnimationController _envelopeController;
  late Animation<double> _envelopeAnimation;

  @override
  void initState() {
    super.initState();

    _envelopeController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _envelopeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _envelopeController, curve: Curves.easeInOut),
    );

    // Démarrer l'animation après un court délai
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        _envelopeController.forward();
      }
    });
  }

  @override
  void dispose() {
    _envelopeController.dispose();
    super.dispose();
  }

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

                // Icône Email avec animation
                Center(
                  child: AnimatedBuilder(
                    animation: _envelopeAnimation,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: 0.8 + (_envelopeAnimation.value * 0.3),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Enveloppe fermée
                            Icon(
                              Icons.mail_outline,
                              size: r.iconSize(30.0),
                              color: const Color(
                                0xFF0084D6,
                              ).withOpacity(1.0 - _envelopeAnimation.value),
                            ),
                            // Enveloppe ouverte
                            Transform.translate(
                              offset: Offset(0, -_envelopeAnimation.value * 15),
                              child: Icon(
                                Icons.mark_email_read,
                                size: r.iconSize(30.0),
                                color: const Color(
                                  0xFF0084D6,
                                ).withOpacity(_envelopeAnimation.value),
                              ),
                            ),
                            // Effet de particules
                            if (_envelopeAnimation.value > 0.6)
                              ...List.generate(3, (index) {
                                return Positioned(
                                  left: (index - 1) * 25.0,
                                  top: -_envelopeAnimation.value * 40,
                                  child: Opacity(
                                    opacity:
                                        (_envelopeAnimation.value - 0.6) * 2.5,
                                    child: Icon(
                                      Icons.star,
                                      size: r.iconSize(5.0),
                                      color: const Color(0xFF0084D6),
                                    ),
                                  ),
                                );
                              }),
                          ],
                        ),
                      );
                    },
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
                        text: widget.email,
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
                      arguments: widget.email,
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
