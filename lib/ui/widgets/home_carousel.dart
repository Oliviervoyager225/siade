import 'package:flutter/material.dart';
import '../../../core/constants/app_font_sizes.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/extensions/context_extensions.dart';
import '../home/home_viewmodel.dart';

class HomeCarousel extends StatelessWidget {
  final HomeViewModel viewModel;

  const HomeCarousel({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final r = context.responsive;

    return Column(
      children: [
        SizedBox(
          height: r.height(28.0),
          child: PageView.builder(
            itemCount: viewModel.slides.length,
            onPageChanged: viewModel.setCarouselIndex,
            itemBuilder: (context, index) {
              final slide = viewModel.slides[index];
              return _buildSlide(context, r, slide, index);
            },
          ),
        ),

        // Indicateurs
        SizedBox(height: r.spacing(AppSpacing.md)),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            viewModel.slides.length,
            (index) => Container(
              margin: EdgeInsets.symmetric(horizontal: r.spacing(1.0)),
              width: r.width(2.0),
              height: r.width(2.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: viewModel.currentCarouselIndex == index
                    ? const Color(0xFF0084D6)
                    : Colors.white.withOpacity(0.5),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSlide(
    BuildContext context,
    r,
    Map<String, String> slide,
    int index,
  ) {
    return Container(
      margin: r.paddingSymmetric(horizontal: 4.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(r.radius(3.0)),
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            const Color(0xFF1A1A2E).withOpacity(0.9),
            const Color(0xFF0084D6).withOpacity(0.7),
          ],
        ),
        border: Border.all(color: const Color(0xFF0084D6), width: 2),
      ),
      child: Row(
        children: [
          // Image
          Expanded(
            flex: 2,
            child: Padding(
              padding: r.paddingAll(4.0),
              child: Image.asset(slide['image']!, fit: BoxFit.contain),
            ),
          ),

          // Texte
          Expanded(
            flex: 3,
            child: Padding(
              padding: r.paddingAll(4.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Logo SIADE
                  Image.asset('assets/images/siade.png', height: r.height(3.0)),
                  SizedBox(height: r.spacing(AppSpacing.md)),

                  Text(
                    slide['title']!,
                    style: TextStyle(
                      fontSize: r.fontSize(4.0),
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: 'Poppins',
                      height: 1.2,
                    ),
                  ),
                  SizedBox(height: r.spacing(AppSpacing.lg)),

                  Text(
                    slide['subtitle']!,
                    style: TextStyle(
                      fontSize: r.fontSize(3.5),
                      fontWeight: FontWeight.w600,
                      color: Colors.white.withOpacity(0.9),
                      fontFamily: 'Poppins',
                    ),
                  ),
                  SizedBox(height: r.spacing(AppSpacing.lg)),

                  ElevatedButton(
                    onPressed: () => viewModel.onVoirPlusPressed(index),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0084D6),
                      padding: r.paddingSymmetric(
                        horizontal: 6.0,
                        vertical: 2.0,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(r.radius(1.5)),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Voir plus',
                          style: TextStyle(
                            fontSize: r.fontSize(AppFontSizes.body),
                            fontFamily: 'Poppins',
                          ),
                        ),
                        SizedBox(width: r.spacing(1.0)),
                        const Icon(Icons.arrow_forward, size: 16),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
