import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:siade/core/constants/app_colors.dart';
import '../../../core/routing/app_router.dart';
import 'login_viewmodel.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_font_sizes.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<LoginViewModel>();
    final r = context.responsive;

    return Scaffold(
      backgroundColor: const Color(0xFF232222),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight:
                  MediaQuery.of(context).size.height -
                  MediaQuery.of(context).padding.top -
                  MediaQuery.of(context).padding.bottom,
            ),
            child: IntrinsicHeight(
              child: Padding(
                padding: r.paddingSymmetric(horizontal: 6.0, vertical: 4.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Spacer(flex: 2),

                    // Titre Connexion
                    Center(
                      child: Text(
                        'Connexion',
                        style: TextStyle(
                          fontSize: r.fontSize(7.0),
                          fontWeight: FontWeight.w900,
                          color: AppColors.textPrimary,
                          fontFamily: 'Poppins',
                          letterSpacing: 2.0,
                        ),
                      ),
                    ),

                    const Spacer(flex: 3),

                    // Email Input
                    _buildTextField(
                      context: context,
                      hintText: 'Email',
                      keyboardType: TextInputType.emailAddress,
                      onChanged: vm.setEmail,
                    ),

                    SizedBox(height: r.spacing(AppSpacing.lg)),

                    // Password Input
                    _buildTextField(
                      context: context,
                      hintText: 'Mot de Passe',
                      obscureText: !vm.isPasswordVisible,
                      onChanged: vm.setPassword,
                      suffixIcon: IconButton(
                        icon: Icon(
                          vm.isPasswordVisible
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: Colors.grey,
                        ),
                        onPressed: vm.togglePasswordVisibility,
                      ),
                    ),

                    SizedBox(height: r.spacing(AppSpacing.sm)),

                    // Forgot Password
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            AppRouter.forgotPassword,
                          );
                        },
                        child: Text(
                          'mot de passe oublié ?',
                          style: TextStyle(
                            color: const Color(0xFF0084D6),
                            fontSize: r.fontSize(AppFontSizes.body),
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ),
                    ),

                    const Spacer(flex: 2),

                    // Login Button
                    ElevatedButton(
                      onPressed: vm.isLoading
                          ? null
                          : () async {
                              await vm.login();
                              if (context.mounted && vm.errorMessage == null) {
                                Navigator.pushReplacementNamed(context, '/');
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
                              'Se Connecter',
                              style: TextStyle(
                                fontSize: r.fontSize(AppFontSizes.title),
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                fontFamily: 'Poppins',
                              ),
                            ),
                    ),

                    const Spacer(flex: 1),

                    // Create Account
                    Center(
                      child: TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, AppRouter.register);
                        },
                        child: Text(
                          'Créer un nouveau compte',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: r.fontSize(AppFontSizes.body),
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ),
                    ),

                    const Spacer(flex: 2),

                    // Error Message
                    if (vm.errorMessage != null)
                      Padding(
                        padding: EdgeInsets.only(
                          bottom: r.spacing(AppSpacing.sm),
                        ),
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

                    // Social Login Divider
                    Text(
                      'Ou continuez avec',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: const Color(0xFF0084D6),
                        fontSize: r.fontSize(AppFontSizes.body),
                        fontFamily: 'Poppins',
                      ),
                    ),

                    SizedBox(height: r.spacing(AppSpacing.md)),

                    // Social Login Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildSocialButton(
                          context: context,
                          imagePath: 'assets/images/Facebook.png',
                          onTap: () => vm.loginWithSocial('Facebook'),
                        ),
                        SizedBox(width: r.spacing(AppSpacing.lg)),
                        _buildSocialButton(
                          context: context,
                          imagePath: 'assets/images/Google.png',
                          onTap: () => vm.loginWithSocial('Google'),
                        ),
                        SizedBox(width: r.spacing(AppSpacing.lg)),
                        _buildSocialButton(
                          context: context,
                          imagePath: 'assets/images/Linkedin.png',
                          onTap: () => vm.loginWithSocial('LinkedIn'),
                        ),
                      ],
                    ),

                    const Spacer(flex: 2),
                  ],
                ),
              ),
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
    bool obscureText = false,
    required Function(String) onChanged,
    Widget? suffixIcon,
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
        obscureText: obscureText,
        onChanged: onChanged,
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
          suffixIcon: suffixIcon,
        ),
      ),
    );
  }

  Widget _buildSocialButton({
    required BuildContext context,
    String? imagePath,
    IconData? icon,
    Color? color,
    required VoidCallback onTap,
  }) {
    final r = context.responsive;

    return InkWell(
      onTap: onTap,
      child: Container(
        width: r.width(13.0),
        height: r.width(13.0),
        decoration: BoxDecoration(
          color: imagePath != null ? Colors.transparent : color,
          shape: BoxShape.circle,
        ),
        child: imagePath != null
            ? ClipOval(child: Image.asset(imagePath, fit: BoxFit.cover))
            : Icon(icon, color: Colors.white, size: r.iconSize(8.0)),
      ),
    );
  }
}
