import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../themes/app_theme.dart';
import 'home_viewmodel.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeViewModel>();

    return Scaffold(
      backgroundColor: AppTheme.bgColor,
      appBar: AppBar(
        title: Text('Accueil', style: AppTheme.titleStyle),
        backgroundColor: AppTheme.appBarColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: vm.loading
            ? const Center(
                child: CircularProgressIndicator(color: AppTheme.primary),
              )
            : vm.error != null
            ? Center(
                child: Text(
                  vm.error!,
                  style: const TextStyle(color: Colors.red),
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Bonjour ${vm.user?.name ?? '...'}',
                    style: AppTheme.headline,
                  ),
                  const SizedBox(height: 12),
                  Text('Email: ${vm.user?.email ?? ''}', style: AppTheme.body),
                ],
              ),
      ),
    );
  }
}
