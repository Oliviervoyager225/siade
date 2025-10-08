import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:siade/core/constants/app_colors.dart';
import 'register_viewmodel.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_font_sizes.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<RegisterViewModel>();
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
            child: Padding(
              padding: r.paddingSymmetric(horizontal: 6.0, vertical: 4.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: r.spacing(AppSpacing.md)),

                  // Logo SIADE
                  Center(
                    child: Text(
                      'Inscription',
                      style: TextStyle(
                        fontSize: r.fontSize(7.0),
                        fontWeight: FontWeight.w900,
                        color: AppColors.textPrimary,
                        fontFamily: 'Poppins',
                        letterSpacing: 2.0,
                      ),
                    ),
                  ),

                  SizedBox(height: r.spacing(AppSpacing.xxl)),

                  // Nom
                  _buildTextField(
                    context: context,
                    hintText: 'Nom',
                    onChanged: vm.setNom,
                  ),

                  SizedBox(height: r.spacing(AppSpacing.md)),

                  // Prénom
                  _buildTextField(
                    context: context,
                    hintText: 'Prénom',
                    onChanged: vm.setPrenom,
                  ),

                  SizedBox(height: r.spacing(AppSpacing.md)),

                  // Email
                  _buildTextField(
                    context: context,
                    hintText: 'Email',
                    keyboardType: TextInputType.emailAddress,
                    onChanged: vm.setEmail,
                  ),

                  SizedBox(height: r.spacing(AppSpacing.md)),

                  // Mot de Passe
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

                  SizedBox(height: r.spacing(AppSpacing.md)),

                  // Confirmer Mot de Passe
                  _buildTextField(
                    context: context,
                    hintText: 'Confirm Mot de Passe',
                    obscureText: !vm.isConfirmPasswordVisible,
                    onChanged: vm.setConfirmPassword,
                    suffixIcon: IconButton(
                      icon: Icon(
                        vm.isConfirmPasswordVisible
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: Colors.grey,
                      ),
                      onPressed: vm.toggleConfirmPasswordVisibility,
                    ),
                  ),

                  SizedBox(height: r.spacing(AppSpacing.md)),

                  // Type de participant (Dropdown)
                  _buildDropdown(context, vm),

                  SizedBox(height: r.spacing(AppSpacing.lg)),

                  // Checkbox conditions
                  Row(
                    children: [
                      Checkbox(
                        value: vm.acceptConditions,
                        onChanged: (value) =>
                            vm.setAcceptConditions(value ?? false),
                        activeColor: const Color(0xFF0084D6),
                        checkColor: Colors.white,
                        side: const BorderSide(color: Colors.white, width: 2),
                      ),
                      Expanded(
                        child: Text(
                          'En continuant, j\'accepte les conditions et la confidentialité',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: r.fontSize(AppFontSizes.caption),
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: r.spacing(AppSpacing.lg)),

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

                  // Bouton S'inscrire
                  ElevatedButton(
                    onPressed: vm.isLoading
                        ? null
                        : () async {
                            await vm.register();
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
                            'S\'inscrire',
                            style: TextStyle(
                              fontSize: r.fontSize(AppFontSizes.title),
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              fontFamily: 'Poppins',
                            ),
                          ),
                  ),

                  SizedBox(height: r.spacing(AppSpacing.md)),

                  // Déjà un compte
                  Center(
                    child: TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/login');
                      },
                      child: Text(
                        'Vous avez déjà un compte',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: r.fontSize(AppFontSizes.body),
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: r.spacing(AppSpacing.md)),

                  // Ou s'inscrire avec
                  Text(
                    'Ou s\'inscrire avec',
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
                        onTap: () => vm.registerWithSocial('Facebook'),
                      ),
                      SizedBox(width: r.spacing(AppSpacing.lg)),
                      _buildSocialButton(
                        context: context,
                        imagePath: 'assets/images/Google.png',
                        onTap: () => vm.registerWithSocial('Google'),
                      ),
                      SizedBox(width: r.spacing(AppSpacing.lg)),
                      _buildSocialButton(
                        context: context,
                        imagePath: 'assets/images/Linkedin.png',
                        onTap: () => vm.registerWithSocial('LinkedIn'),
                      ),
                    ],
                  ),

                  SizedBox(height: r.spacing(AppSpacing.lg)),
                ],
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

  Widget _buildDropdown(BuildContext context, RegisterViewModel vm) {
    final r = context.responsive;

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFE8EDF2),
        borderRadius: BorderRadius.circular(r.radius(2.0)),
        border: Border.all(color: const Color(0xFF0084D6), width: 2),
      ),
      padding: EdgeInsets.symmetric(horizontal: r.width(5.0)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          hint: Text(
            'Type de participant',
            style: TextStyle(
              color: const Color(0xFF999999),
              fontSize: r.fontSize(AppFontSizes.body),
              fontFamily: 'Poppins',
            ),
          ),
          value: vm.typeParticipant.isEmpty ? null : vm.typeParticipant,
          icon: const Icon(Icons.arrow_drop_down, color: Color(0xFF666666)),
          style: TextStyle(
            color: const Color(0xFF666666),
            fontSize: r.fontSize(AppFontSizes.body),
            fontFamily: 'Poppins',
          ),
          items: const [
            DropdownMenuItem(value: 'Visiteur', child: Text('Visiteur')),
            DropdownMenuItem(value: 'Exposant', child: Text('Exposant')),
            DropdownMenuItem(
              value: 'Conférencier',
              child: Text('Conférencier'),
            ),
            DropdownMenuItem(value: 'Presse', child: Text('Presse')),
            DropdownMenuItem(value: 'Autre', child: Text('Autre')),
          ],
          onChanged: (value) {
            if (value != null) {
              vm.setTypeParticipant(value);
            }
          },
        ),
      ),
    );
  }

  Widget _buildSocialButton({
    required BuildContext context,
    required String imagePath,
    required VoidCallback onTap,
  }) {
    final r = context.responsive;

    return InkWell(
      onTap: onTap,
      child: Container(
        width: r.width(13.0),
        height: r.width(13.0),
        decoration: const BoxDecoration(
          color: Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: ClipOval(child: Image.asset(imagePath, fit: BoxFit.cover)),
      ),
    );
  }
}
