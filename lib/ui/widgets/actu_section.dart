import 'package:flutter/material.dart';
import '../../../core/constants/app_font_sizes.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/extensions/context_extensions.dart';
import '../home/home_viewmodel.dart';
import 'post_card.dart';

class ActuSection extends StatelessWidget {
  final HomeViewModel viewModel;

  const ActuSection({super.key, required this.viewModel});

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
                'Actu SIADE',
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
                      'TOUTE L\'ACTU',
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

        // Catégories
        _buildCategories(context, r),

        SizedBox(height: r.spacing(AppSpacing.lg)),

        // Posts
        ...viewModel.posts.map(
          (post) => PostCard(post: post, viewModel: viewModel),
        ),
      ],
    );
  }

  Widget _buildCategories(BuildContext context, r) {
    return SizedBox(
      height: r.height(6.0),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: r.paddingSymmetric(horizontal: 4.0),
        itemCount: viewModel.actuCategories.length,
        itemBuilder: (context, index) {
          final category = viewModel.actuCategories[index];
          final isSelected = viewModel.selectedActuCategory == category;
          return GestureDetector(
            onTap: () => viewModel.setActuCategory(category),
            child: Container(
              margin: EdgeInsets.only(right: r.spacing(2.0)),
              padding: r.paddingSymmetric(horizontal: 6.0, vertical: 2.0),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFF0084D6)
                    : Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(r.radius(6.0)),
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFF0084D6)
                      : Colors.white.withOpacity(0.3),
                ),
              ),
              child: Center(
                child: Text(
                  category,
                  style: TextStyle(
                    fontSize: r.fontSize(AppFontSizes.caption),
                    color: Colors.white,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
