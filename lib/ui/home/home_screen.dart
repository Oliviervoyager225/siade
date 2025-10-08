import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/siade_background_colors.dart';
import '../../core/constants/app_font_sizes.dart';
import '../../core/extensions/context_extensions.dart';
import 'home_view.dart';
import 'home_viewmodel.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeViewModel()..loadData(),
      child: Consumer<HomeViewModel>(
        builder: (context, viewModel, _) {
          final r = context.responsive;

          return Scaffold(
            body: SiadeBackground(
              child: SafeArea(
                child: viewModel.loading
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFF0084D6),
                        ),
                      )
                    : viewModel.error != null
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Erreur: ${viewModel.error}',
                              style: const TextStyle(color: Colors.red),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: viewModel.loadData,
                              child: const Text('Réessayer'),
                            ),
                          ],
                        ),
                      )
                    : HomeView(viewModel: viewModel),
              ),
            ),
            bottomNavigationBar: _buildBottomNavBar(context, viewModel, r),
          );
        },
      ),
    );
  }

  Widget _buildBottomNavBar(BuildContext context, HomeViewModel viewModel, r) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF000000),
        border: Border(top: BorderSide(color: Color(0xFF0084D6), width: 2)),
      ),
      child: BottomNavigationBar(
        currentIndex: viewModel.currentBottomIndex,
        onTap: viewModel.setBottomNavIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.black,
        selectedItemColor: const Color(0xFF0084D6),
        unselectedItemColor: Colors.white.withOpacity(0.6),
        selectedFontSize: r.fontSize(AppFontSizes.caption),
        unselectedFontSize: r.fontSize(AppFontSizes.caption),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.photo_library),
            label: 'Galerie',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Messagerie'),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on),
            label: 'Localisation',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
