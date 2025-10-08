import 'package:flutter/material.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/extensions/context_extensions.dart';
import '../widgets/actu_section.dart';
import '../widgets/exposant_section.dart';
import '../widgets/home_carousel.dart';
import '../widgets/home_header.dart';
import 'home_viewmodel.dart';

class HomeView extends StatelessWidget {
  final HomeViewModel viewModel;

  const HomeView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final r = context.responsive;

    return Column(
      children: [
        // Header
        HomeHeader(viewModel: viewModel),

        // Content
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: r.spacing(AppSpacing.md)),

                // Carousel
                HomeCarousel(viewModel: viewModel),

                SizedBox(height: r.spacing(AppSpacing.xl)),

                // Liste des exposants
                ExposantsSection(viewModel: viewModel),

                SizedBox(height: r.spacing(AppSpacing.xl)),

                // Actu SIADE
                ActuSection(viewModel: viewModel),

                SizedBox(height: r.spacing(AppSpacing.xxl)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
