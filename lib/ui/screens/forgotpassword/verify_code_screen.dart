import 'package:flutter/material.dart';
import 'package:siade/core/constants/app_colors.dart';
import 'package:siade/core/extensions/context_extensions.dart';
import '../../../core/constants/app_font_sizes.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/routing/app_router.dart';

class VerifyCodeScreen extends StatefulWidget {
  final String email;

  const VerifyCodeScreen({super.key, required this.email});

  @override
  State<VerifyCodeScreen> createState() => _VerifyCodeScreenState();
}

class _VerifyCodeScreenState extends State<VerifyCodeScreen> {
  final List<String> _code = ['', '', '', ''];
  int _currentIndex = 0;

  void _onNumberPressed(String number) {
    if (_currentIndex < 4) {
      setState(() {
        _code[_currentIndex] = number;
        if (_currentIndex < 3) {
          _currentIndex++;
        }
      });
    }
  }

  void _onBackspace() {
    if (_currentIndex > 0 || _code[_currentIndex].isNotEmpty) {
      setState(() {
        _code[_currentIndex] = '';
        if (_currentIndex > 0) {
          _currentIndex--;
        }
      });
    }
  }

  bool get _isCodeComplete => _code.every((digit) => digit.isNotEmpty);

  void _verifyCode() async {
    final code = _code.join();

    // Simuler la vérification avec le backend
    setState(() {
      // Optionnel: afficher un loader pendant la vérification
    });

    try {
      // TODO: Vérifier le code avec le backend
      await Future.delayed(const Duration(seconds: 1)); // Simule l'appel API

      print('Code vérifié: $code');

      if (mounted) {
        // Afficher un message de succès
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Code vérifié avec succès !'),
            backgroundColor: Color(0xFF0084D6),
            duration: Duration(seconds: 2),
          ),
        );

        // Attendre un peu pour que l'utilisateur voie le message
        await Future.delayed(const Duration(milliseconds: 500));

        // Rediriger vers home_screen
        if (mounted) {
          Navigator.of(context).pushNamedAndRemoveUntil(
            AppRouter.home,
            (route) => false, // Supprime toutes les routes précédentes
          );
        }
      }
    } catch (e) {
      // En cas d'erreur
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Code incorrect: $e'),
            backgroundColor: Colors.red,
          ),
        );

        // Réinitialiser le code
        setState(() {
          _code.fillRange(0, 4, '');
          _currentIndex = 0;
        });
      }
    }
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
                    fontSize: r.fontSize(5.0),
                    fontWeight: FontWeight.w900,
                    color: AppColors.textPrimary,
                    fontFamily: 'Poppins',
                  ),
                ),

                SizedBox(height: r.spacing(AppSpacing.xl)),

                // Titre Vérifier
                Text(
                  'Vérifier',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: r.fontSize(7.0),
                    fontWeight: FontWeight.w900,
                    color: AppColors.textPrimary,
                    fontFamily: 'Poppins',
                  ),
                ),

                SizedBox(height: r.spacing(AppSpacing.md)),

                // Description
                Text(
                  'Veuillez saisir le code que nous vous avons envoyé par e-mail',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: r.fontSize(AppFontSizes.body),
                    color: AppColors.textPrimary,
                    fontFamily: 'Poppins',
                  ),
                ),

                SizedBox(height: r.spacing(AppSpacing.xxl)),

                // Code Input Boxes
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(4, (index) {
                    return Container(
                      margin: EdgeInsets.symmetric(horizontal: r.width(2.0)),
                      width: r.width(15.0),
                      height: r.width(15.0),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8EDF2),
                        borderRadius: BorderRadius.circular(r.radius(2.0)),
                        border: Border.all(
                          color: _currentIndex == index
                              ? const Color(0xFF0084D6)
                              : Colors.grey,
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          _code[index],
                          style: TextStyle(
                            fontSize: r.fontSize(8.0),
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF666666),
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ),
                    );
                  }),
                ),

                SizedBox(height: r.spacing(AppSpacing.md)),

                // Renvoyer le code
                Center(
                  child: Column(
                    children: [
                      Text(
                        'Vous n\'avez pas reçu le code ?',
                        style: TextStyle(
                          fontSize: r.fontSize(AppFontSizes.caption),
                          color: AppColors.textPrimary,
                          fontFamily: 'Poppins',
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          // TODO: Renvoyer le code
                        },
                        child: Text(
                          'Renvoyer le code',
                          style: TextStyle(
                            fontSize: r.fontSize(AppFontSizes.body),
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: r.spacing(AppSpacing.md)),

                // Progress indicator
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '1 sur 2',
                      style: TextStyle(
                        fontSize: r.fontSize(AppFontSizes.caption),
                        color: const Color(0xFF0084D6),
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ],
                ),

                SizedBox(height: r.spacing(AppSpacing.sm)),

                // Progress bar
                Padding(
                  padding: r.paddingSymmetric(horizontal: 20.0),
                  child: LinearProgressIndicator(
                    value: 0.5,
                    backgroundColor: Colors.grey,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Color(0xFF0084D6),
                    ),
                  ),
                ),

                SizedBox(height: r.spacing(AppSpacing.xxl)),

                // Bouton Vérifier
                ElevatedButton(
                  onPressed: _isCodeComplete ? _verifyCode : null,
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
                    'Vérifier',
                    style: TextStyle(
                      fontSize: r.fontSize(AppFontSizes.title),
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: 'Poppins',
                    ),
                  ),
                ),

                SizedBox(height: r.spacing(AppSpacing.xxl)),

                // Clavier numérique
                _buildNumericKeyboard(r),

                SizedBox(height: r.spacing(AppSpacing.md)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNumericKeyboard(r) {
    return Container(
      padding: EdgeInsets.all(r.spacing(2.0)),
      child: Column(
        children: [
          Row(
            children: [_buildKey('1', r), _buildKey('2', r), _buildKey('3', r)],
          ),
          SizedBox(height: r.spacing(2.0)),
          Row(
            children: [_buildKey('4', r), _buildKey('5', r), _buildKey('6', r)],
          ),
          SizedBox(height: r.spacing(2.0)),
          Row(
            children: [_buildKey('7', r), _buildKey('8', r), _buildKey('9', r)],
          ),
          SizedBox(height: r.spacing(2.0)),
          Row(
            children: [
              Expanded(child: Container()),
              _buildKey('0', r),
              _buildBackspaceKey(r),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildKey(String number, r) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(r.spacing(1.0)),
        child: Material(
          color: const Color(0xFF666666),
          borderRadius: BorderRadius.circular(r.radius(2.0)),
          child: InkWell(
            onTap: () => _onNumberPressed(number),
            borderRadius: BorderRadius.circular(r.radius(2.0)),
            child: Container(
              height: r.height(8.0),
              alignment: Alignment.center,
              child: Text(
                number,
                style: TextStyle(
                  fontSize: r.fontSize(7.0),
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontFamily: 'Poppins',
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackspaceKey(r) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(r.spacing(1.0)),
        child: Material(
          color: const Color(0xFFAAAAAA),
          borderRadius: BorderRadius.circular(r.radius(2.0)),
          child: InkWell(
            onTap: _onBackspace,
            borderRadius: BorderRadius.circular(r.radius(2.0)),
            child: Container(
              height: r.height(8.0),
              alignment: Alignment.center,
              child: Icon(
                Icons.backspace_outlined,
                color: Colors.white,
                size: r.iconSize(7.0),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
