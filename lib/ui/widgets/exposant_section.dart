import 'package:flutter/material.dart';
import '../../../core/constants/app_font_sizes.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/extensions/context_extensions.dart';
import '../home/home_viewmodel.dart';

class ExposantsSection extends StatelessWidget {
  final HomeViewModel viewModel;

  const ExposantsSection({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final r = context.responsive;

    return Column(
      children: [
        // Header
        Padding(
          padding: r.paddingSymmetric(horizontal: 4.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Liste des exposants',
                style: TextStyle(
                  fontSize: r.fontSize(5.0),
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontFamily: 'Poppins',
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Row(
                  children: [
                    Text(
                      'TOUT VOIR',
                      style: TextStyle(
                        fontSize: r.fontSize(AppFontSizes.caption),
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: Colors.white),
                  ],
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: r.spacing(AppSpacing.md)),

        // Liste horizontale
        SizedBox(
          height: r.height(18.0),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: r.paddingSymmetric(horizontal: 4.0),
            itemCount: viewModel.exposants.length,
            itemBuilder: (context, index) {
              final exposant = viewModel.exposants[index];
              return _buildExposantCard(context, r, exposant);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildExposantCard(
    BuildContext context,
    r,
    Map<String, String> exposant,
  ) {
    return GestureDetector(
      onTap: () => viewModel.onExposantPressed(exposant['name']!),
      child: Container(
        width: r.width(28.0),
        margin: EdgeInsets.only(right: r.spacing(3.0)),
        child: Column(
          children: [
            Container(
              width: r.width(24.0),
              height: r.width(24.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(r.radius(3.0)),
                image: DecorationImage(
                  image: AssetImage(exposant['image']!),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: r.spacing(AppSpacing.sm)),
            Text(
              exposant['name']!,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: r.fontSize(AppFontSizes.caption),
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontFamily: 'Poppins',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
