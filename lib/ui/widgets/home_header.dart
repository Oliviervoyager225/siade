import 'package:flutter/material.dart';
import '../../../core/extensions/context_extensions.dart';
import '../home/home_viewmodel.dart';

class HomeHeader extends StatelessWidget {
  final HomeViewModel viewModel;

  const HomeHeader({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final r = context.responsive;

    return Container(
      padding: r.paddingSymmetric(horizontal: 5.0, vertical: 3.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo SIADE
          Image.asset('assets/images/siade.png', height: r.height(4.0)),

          // Logo SaH Analytics
          Image.asset('assets/images/sahanalytics.png', height: r.height(4.0)),

          // Bouton Menu
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.menu, color: Colors.black),
              onPressed: viewModel.onMenuPressed,
            ),
          ),
        ],
      ),
    );
  }
}
