import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:siade/core/constants/app_colors.dart';
import 'forgot_password_viewmodel.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_font_sizes.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ForgotPasswordViewModel>();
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
                    letterSpacing: 1.0,
                  ),
                ),

                SizedBox(height: r.spacing(AppSpacing.xxl)),

                // Description
                Text(
                  'Nous vous enverrons par e-mail un lien pour réinitialiser votre mot de passe.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: r.fontSize(AppFontSizes.body),
                    color: AppColors.textPrimary,
                    fontFamily: 'Poppins',
                  ),
                ),

                SizedBox(height: r.spacing(AppSpacing.xxl1)),

                // Label Email
                Text(
                  'Email',
                  style: TextStyle(
                    fontSize: r.fontSize(AppFontSizes.body),
                    color: AppColors.textPrimary,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                  ),
                ),

                SizedBox(height: r.spacing(AppSpacing.md)),

                // Email Input
                _buildTextField(
                  context: context,
                  hintText: 'Exemple@gmail.com',
                  keyboardType: TextInputType.emailAddress,
                  onChanged: vm.setEmail,
                  enabled: !vm.emailSent,
                ),

                SizedBox(height: r.spacing(AppSpacing.xxl)),

                // Error Message
                if (vm.errorMessage != null)
                  Padding(
                    padding: EdgeInsets.only(bottom: r.spacing(AppSpacing.md)),
                    child: Text(
                      vm.errorMessage!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: r.fontSize(AppFontSizes.caption),
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ),

                // Success Message
                if (vm.emailSent)
                  Padding(
                    padding: EdgeInsets.only(bottom: r.spacing(AppSpacing.md)),
                    child: Text(
                      'Email envoyé avec succès ! Vérifiez votre boîte de réception.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: const Color(0xFF00C853),
                        fontSize: r.fontSize(AppFontSizes.body),
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ),

                // Bouton Envoyer
                ElevatedButton(
                  onPressed: vm.isLoading || vm.emailSent
                      ? null
                      : () async {
                          final success = await vm.sendResetEmail();
                          if (success && context.mounted) {
                            Navigator.pushNamed(
                              context,
                              '/email-sent',
                              arguments: vm.email,
                            );
                          }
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
                  child: vm.isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Text(
                          'Envoyer',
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

  Widget _buildTextField({
    required BuildContext context,
    required String hintText,
    TextInputType? keyboardType,
    required Function(String) onChanged,
    bool enabled = true,
  }) {
    final r = context.responsive;

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFE8EDF2),
        borderRadius: BorderRadius.circular(r.radius(2.0)),
        border: Border.all(color: const Color(0xFF0084D6), width: 2),
      ),
      child: TextField(
        keyboardType: keyboardType,
        onChanged: onChanged,
        enabled: enabled,
        style: TextStyle(
          color: const Color(0xFF666666),
          fontSize: r.fontSize(AppFontSizes.body),
          fontFamily: 'Poppins',
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: const Color(0xFF999999),
            fontSize: r.fontSize(AppFontSizes.body),
            fontFamily: 'Poppins',
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: r.width(5.0),
            vertical: r.height(2.0),
          ),
        ),
      ),
    );
  }
}
